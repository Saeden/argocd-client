# V1alpha1ApplicationSetStatus

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**application_status** | Option<[**Vec<models::V1alpha1ApplicationSetApplicationStatus>**](V1alpha1ApplicationSetApplicationStatus.md)> |  | [optional]
**conditions** | Option<[**Vec<models::V1alpha1ApplicationSetCondition>**](V1alpha1ApplicationSetCondition.md)> |  | [optional]
**health** | Option<[**models::V1alpha1HealthStatus**](V1alpha1HealthStatus.md)> |  | [optional]
**resources** | Option<[**Vec<models::Applicationv1alpha1ResourceStatus>**](Applicationv1alpha1ResourceStatus.md)> | Resources is a list of Applications resources managed by this application set. | [optional]
**resources_count** | Option<**i64**> | ResourcesCount is the total number of resources managed by this application set. The count may be higher than actual number of items in the Resources field when the number of managed resources exceeds the limit imposed by the controller (to avoid making the status field too large). | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


