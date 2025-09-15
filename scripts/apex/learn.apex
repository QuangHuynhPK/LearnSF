List<Order__c> orders = [SELECT Id FROM Order__c];
delete orders;

List<Figure__c> figures = [SELECT Id FROM Figure__c];
delete figures;

List<Anime__c> animes = [SELECT Id FROM Anime__c];
delete animes;

List<Customer> customers = [SELECT Id FROM Customer];
delete customers;