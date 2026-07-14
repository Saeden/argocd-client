--------------------------------------------------------------------

## Updating the ArgoCD spec / Regenerating the client

The ArgoCD OpenAPI spec contains path parameters whose names contain dots
(e.g. `id.value`, `application.metadata.name`). The openapi-generator Rust
template emits these directly into Rust's `format!` macro, which does **not**
support dots in named arguments, so the generated client fails to compile with:

```
error: invalid format string: field access isn't supported
```

To work around this, use `scripts/fetch-swagger.sh` to download and sanitize
the spec before generating the client. The script downloads the swagger spec
for a given ArgoCD release tag, replaces `.` with `_` in all dotted path
parameter names (in both the path placeholders and the parameter definitions),
and annotates the output with the source version.

```bash
# Download + sanitize the spec for a specific ArgoCD release:
# https://github.com/argoproj/argo-cd/releases

```bash
VERSION=v3.4.5 #latest
./scripts/fetch-swagger.sh v3.4.5 swagger-${VERSION}.json
```

# Then regenerate the client from the produced swagger.json, e.g.:
`openapi-generator-cli generate -i swagger-{VERSION}.json -g rust -o .`
```

The resulting `swagger.json` includes an `x-argocd-version` field recording the
ArgoCD release it was generated from.
