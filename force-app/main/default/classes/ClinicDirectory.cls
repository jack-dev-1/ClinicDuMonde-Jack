public with sharing class ClinicDirectory {
    @AuraEnabled(cacheable=true)
    public static List<Clinic__c> search(String keyword) {
        String pattern = '%' + (keyword == null ? '' : keyword.trim()) + '%';
        return [SELECT Id, Clinic_Name__c, Product_Count__c FROM Clinic__c WHERE Clinic_Name__c LIKE :pattern WITH USER_MODE ORDER BY Clinic_Name__c LIMIT 100];
    }
    @AuraEnabled(cacheable=true)
    public static List<Pharmaceutical_Item__c> products(Id clinicId) {
        return [SELECT Id, Drug_Name__c, Quantity_In_Stock__c, Drug_Cost__c, Dosage__c FROM Pharmaceutical_Item__c WHERE Clinic__c = :clinicId WITH USER_MODE ORDER BY Drug_Name__c LIMIT 200];
    }
}