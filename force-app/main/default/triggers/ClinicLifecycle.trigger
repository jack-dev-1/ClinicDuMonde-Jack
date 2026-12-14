trigger ClinicLifecycle on Clinic__c (before insert, before update, after insert) {
    if (Trigger.isBefore) {
        for (Clinic__c entry : Trigger.new) {
            if (entry.Clinic_Name__c != null) entry.Clinic_Name__c = entry.Clinic_Name__c.trim().toUpperCase();
        }
    } else {
        ClinicNotification.sendDigest(Trigger.new);
    }
}