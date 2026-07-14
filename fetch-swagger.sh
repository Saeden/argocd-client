#!/usr/bin/env bash
#
# fetch-swagger.sh
#
# Download the ArgoCD OpenAPI (swagger) spec for a given release tag and
# sanitize it so it can be fed to the openapi-generator Rust client generator.
#
# WHY THE SANITIZATION IS NEEDED
# ------------------------------
# ArgoCD's spec contains path parameters whose names contain dots, e.g.
# `id.value`, `application.metadata.name`, `creds.url`, `repo.repo`, etc.
# The openapi-generator Rust template emits these names directly into Rust's
# `format!` macro, producing code like:
#
#     format!("{}/api/v1/clusters/{id.value}", base, id.value=urlencode(...))
#
# Rust's `format!` does NOT support dots (field-access syntax) in named
# format arguments, so `cargo check` fails with:
#     error: invalid format string: field access isn't supported
#
# To fix this we rewrite every dotted PATH PARAMETER name (both in the path
# `{...}` placeholder and in the matching parameters[].name) by replacing
# `.` with `_`. ArgoCD matches paths by position, not by parameter name, so
# this rename is safe.
#
set -euo pipefail

usage() {
  echo "Usage: scripts/fetch-swagger.sh <argocd-version-tag> [output-path]" >&2
  echo "  <argocd-version-tag>  Upstream argoproj/argo-cd git tag, e.g. v3.0.0" >&2
  echo "  [output-path]         Where to write the result (default: swagger.json)" >&2
  exit 1
}

TAG="${1:-}"
OUTPUT="${2:-swagger.json}"

[ -n "$TAG" ] || usage

command -v jq >/dev/null 2>&1 || {
  echo "error: 'jq' is required but not installed" >&2
  exit 1
}

SOURCE_URL="https://raw.githubusercontent.com/argoproj/argo-cd/${TAG}/assets/swagger.json"

echo "Downloading ArgoCD swagger.json for ${TAG} ..."
TMP_RAW="$(mktemp)"
trap 'rm -f "$TMP_RAW"' EXIT

if command -v curl >/dev/null 2>&1; then
  curl -fsSL "$SOURCE_URL" -o "$TMP_RAW" || {
    echo "error: failed to download $SOURCE_URL (is '${TAG}' a valid ArgoCD tag?)" >&2
    exit 1
  }
elif command -v wget >/dev/null 2>&1; then
  wget -q -O "$TMP_RAW" "$SOURCE_URL" || {
    echo "error: failed to download $SOURCE_URL (is '${TAG}' a valid ArgoCD tag?)" >&2
    exit 1
  }
else
  echo "error: neither 'curl' nor 'wget' is available to download the spec." >&2
  exit 1
fi

echo "Sanitizing dotted path parameters and annotating with version ${TAG} ..."

# The jq program below:
#  1. Rewrites `{a.b.c}` placeholders inside each path key -> `{a_b_c}`
#     (only inside braces; dots elsewhere, like /api/version, are untouched).
#  2. Rewrites each path parameter's `name` (in == "path") replacing "." with "_".
#  3. Adds top-level annotations recording the source ArgoCD version and URL.
jq \
  --arg tag "$TAG" \
  --arg src "$SOURCE_URL" '
  # helper: within a path string, replace dots that are inside {...} with _
  def sanitize_path:
    gsub("\\{(?<p>[^}]+)\\}"; "{" + (.p | gsub("\\."; "_")) + "}");

  # rewrite path keys
  .paths |= (
    with_entries(.key |= sanitize_path)
  )
  # rewrite path-parameter names in every operation
  | .paths |= (
      map_values(
        map_values(
          if type == "object" and has("parameters") then
            .parameters |= map(
              if .in == "path" and (.name | type == "string") then
                .name |= gsub("\\."; "_")
              else . end
            )
          else . end
        )
      )
    )
  # annotate with the source version
  | . + { "x-argocd-version": $tag, "x-argocd-source-url": $src }
  ' "$TMP_RAW" > "$OUTPUT"

echo "Wrote sanitized swagger.json for ArgoCD ${TAG} to ${OUTPUT}"
