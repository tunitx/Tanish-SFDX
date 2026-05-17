public class TriggerFactory {
    
    public static void execute(Schema.SObjectType objectRef){
        execute(objectRef, 1); 
    }

    public static void execute(Schema.SObjectType objectRef, Integer maxDepth){
        String objectName = objectRef.getDescribe().getName();
        
        if(TriggerFactoryManager.isObjectBypassed(objectName)){
            System.debug(LoggingLevel.WARN, objectName + ' has been bypassed from the trigger');
            return;
        }

        Integer currentDepth = TriggerFactoryManager.getRecursionDepthForObject(objectName);
        
        if(currentDepth < maxDepth){
            TriggerFactoryManager.incrementDepth(objectName);

            try {
                routeToHandler(objectName);
            } 
            finally {
                TriggerFactoryManager.decrementDepth(objectName);
            } 
        }
        
    }

    private static void routeToHandler(String objectName){

        TriggerHandlerBase handlerClass = TriggerFactoryManager.getHandler(objectName);

        if(Trigger.isBefore) {
            handlerClass.bulkBefore();

            if(Trigger.isInsert) handlerClass.beforeInsert(Trigger.new);
            if(Trigger.isUpdate) handlerClass.beforeUpdate(Trigger.new, Trigger.oldMap);
            if(Trigger.isDelete) handlerClass.beforeDelete(Trigger.old);
        }

        if(Trigger.isAfter) {
            handlerClass.bulkAfter();

            if(Trigger.isInsert)   handlerClass.afterInsert(Trigger.new);
            if(Trigger.isUpdate)   handlerClass.afterUpdate(Trigger.new, Trigger.oldMap);
            if(Trigger.isDelete)   handlerClass.afterDelete(Trigger.old);
            if(Trigger.isUndelete) handlerClass.afterUndelete(Trigger.new);
        }

        handlerClass.andFinally();
    }
}