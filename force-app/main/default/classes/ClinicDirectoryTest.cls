@IsTest private class ClinicDirectoryTest {
    @IsTest static void workflow() {
        Clinic__c c = new Clinic__c(Clinic_Name__c='Clinique Laval');
        insert c;
        System.assertEquals('CLINIQUE LAVAL', [SELECT Clinic_Name__c FROM Clinic__c WHERE Id=:c.Id].Clinic_Name__c);
        Pharmaceutical_Item__c p = new Pharmaceutical_Item__c(Clinic__c=c.Id, Drug_Name__c='Paracetamol', Quantity_In_Stock__c=12);
        insert p;
        System.assertEquals(1, ClinicDirectory.search('Laval').size());
        System.assertEquals(1, ClinicDirectory.products(c.Id).size());
        System.assertEquals(1, [SELECT Product_Count__c FROM Clinic__c WHERE Id=:c.Id].Product_Count__c);
        p.Quantity_In_Stock__c=5;
        System.assertEquals(false, Database.update(p,false).isSuccess());
        System.assertEquals(false, Database.insert(new Clinic__c(Clinic_Name__c='ABC'),false).isSuccess());
    }
}