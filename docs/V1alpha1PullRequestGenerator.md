# V1alpha1PullRequestGenerator

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**azuredevops** | Option<[**models::V1alpha1PullRequestGeneratorAzureDevOps**](V1alpha1PullRequestGeneratorAzureDevOps.md)> |  | [optional]
**bitbucket** | Option<[**models::V1alpha1PullRequestGeneratorBitbucket**](V1alpha1PullRequestGeneratorBitbucket.md)> |  | [optional]
**bitbucket_server** | Option<[**models::V1alpha1PullRequestGeneratorBitbucketServer**](V1alpha1PullRequestGeneratorBitbucketServer.md)> |  | [optional]
**continue_on_repo_not_found_error** | Option<**bool**> | ContinueOnRepoNotFoundError is a flag to continue the ApplicationSet Pull Request generator parameters generation even if the repository is not found. | [optional]
**filters** | Option<[**Vec<models::V1alpha1PullRequestGeneratorFilter>**](V1alpha1PullRequestGeneratorFilter.md)> | Filters for which pull requests should be considered. | [optional]
**gitea** | Option<[**models::V1alpha1PullRequestGeneratorGitea**](V1alpha1PullRequestGeneratorGitea.md)> |  | [optional]
**github** | Option<[**models::V1alpha1PullRequestGeneratorGithub**](V1alpha1PullRequestGeneratorGithub.md)> |  | [optional]
**gitlab** | Option<[**models::V1alpha1PullRequestGeneratorGitLab**](V1alpha1PullRequestGeneratorGitLab.md)> |  | [optional]
**requeue_after_seconds** | Option<**i64**> | Standard parameters. | [optional]
**template** | Option<[**models::V1alpha1ApplicationSetTemplate**](V1alpha1ApplicationSetTemplate.md)> |  | [optional]
**values** | Option<**std::collections::HashMap<String, String>**> |  | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


