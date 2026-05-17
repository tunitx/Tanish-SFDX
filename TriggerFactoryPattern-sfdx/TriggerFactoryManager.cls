public class TriggerFactoryManager {
    private static Map<String,Integer> objectToRecursionDepth = new Map<String, Integer>();
    private static Map<String, String> objectToHandler = new Map<String,String>{
        'Account' => 'AccountTriggerHandler'
    };

    private static Set<String> byPassedObjects = new Set<String>();

    public static void incrementDepth(String objectName){
        objectToRecursionDepth.put(objectName, objectToRecursionDepth.get(objectName) + 1 );
    }

    public static void decrementDepth(String objectName){
        objectToRecursionDepth.put(objectName, objectToRecursionDepth.get(objectName) - 1 );
    }

    public static Integer getRecursionDepthForObject(String objectName){
        return objectToRecursionDepth.get(objectName); 
    }

    public static TriggerHandlerBase getHandler(String objectName){
         String handlerName = objectToHandler.get(objectName);

        if(handlerName == null) {
            System.debug(LoggingLevel.ERROR,
                'Handler not found for: ' + objectName);
            throw new TriggerFactoryException(
                'Handler not found for: ' + objectName);
        }

        Type handlerType = Type.forName(handlerName);

        if(handlerType == null) {
            throw new TriggerFactoryException(
                'Class does not exist: ' + handlerName);
        }

        TriggerHandlerBase handlerClass = (TriggerHandlerBase) handlerType.newInstance();

        return handlerClass;
    }

    public static void bypassTheObject(String objectName){
        byPassedObjects.add(objectName);
    }

    public static void unBypassTheObject(String objectName){
        byPassedObjects.remove(objectName);
    }

    public static void unBypassAllObjects(){
        byPassedObjects.clear();
    }

    public static Boolean isObjectBypassed(String objectName){
        return byPassedObjects.contains(objectName);
    }
}