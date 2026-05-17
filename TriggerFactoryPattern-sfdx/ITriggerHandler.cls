public interface ITriggerHandler {
    void bulkBBefore();
    void bulkAfter();

    void beforeInsert(List<SObject> newRecords);
    void beforeUpdate(List<SObject> newRecords, Map<Id, SObject> oldMap);
    void afterInsert(List<SObject> newRecords);
    void beforeDelete(List<Sobject> oldRecords);
    void afterUpdate(List<SObject> newRecords, Map<Id, SObject> oldMap);
    void afterDelete(List<SObject> oldRecords);
    void afterUndelete(List<SObject> newRecords);

    void andFinally();
}