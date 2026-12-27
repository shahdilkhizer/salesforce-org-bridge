public with sharing class BridgeHealthCheck {
    @AuraEnabled(cacheable=true)
    public static String ping() {
        return 'Salesforce Org Bridge is connected.';
    }
}
