public class ClinicNotification {
    public static void sendDigest(List<Clinic__c> records) {
        List<String> names = new List<String>();
        for (Clinic__c record : records) names.add(record.Clinic_Name__c);
        Messaging.SingleEmailMessage message = new Messaging.SingleEmailMessage();
     message.setToAddresses(new String[] {'jackyoptop@gmail.com'});
        message.setSubject('Enregistrement de clinique');
        message.setPlainTextBody('Nouvelles cliniques :\n' + String.join(names, '\n'));
        Messaging.sendEmail(new Messaging.SingleEmailMessage[] {message});
    }
}