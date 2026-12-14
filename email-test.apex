Messaging.SingleEmailMessage msg = new Messaging.SingleEmailMessage();
msg.setToAddresses(new String[]{'jackyoptop@gmail.com'});
msg.setSubject('Test ClinicDuMonde');
msg.setPlainTextBody('Test de notification Salesforce.');
Messaging.SendEmailResult[] results = Messaging.sendEmail(new Messaging.SingleEmailMessage[]{msg}, false);
System.debug('EMAIL_SUCCESS: ' + results[0].isSuccess());
System.debug('EMAIL_ERRORS: ' + results[0].getErrors());
