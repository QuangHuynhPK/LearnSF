/**
 * This class contains unit tests for validating the behavior of Apex classes
 * and triggers.
 *
 * Unit tests are class methods that verify whether a particular piece
 * of code is working properly. Unit test methods take no arguments,
 * commit no data to the database, and are flagged with the testMethod
 * keyword in the method definition.
 *
 * All test methods in an org are executed whenever Apex code is deployed
 * to a production org to confirm correctness, ensure code
 * coverage, and prevent regressions. All Apex classes are
 * required to have at least 75% code coverage in order to be deployed
 * to a production org. In addition, all triggers must have some code coverage.
 * 
 * The @isTest class annotation indicates this class only contains test
 * methods. Classes defined with the @isTest annotation do not count against
 * the org size limit for all Apex scripts.
 *
 * See the Apex Language Reference for more information about Testing and Code Coverage.
 */
@isTest
private class DiscountCalculatorTest {
    
    private static Map<String, Id> createTestCustomerAndFigure(Decimal figurePrice) {
    Customer customer = new Customer(Name = 'Test Customer');
    insert customer;

    Figure__c figure = new Figure__c(Name = 'Test Figure', Price__c = figurePrice);
    insert figure;

    Map<String, Id> result = new Map<String, Id>();
    result.put('customerId', customer.Id);
    result.put('figureId', figure.Id);

    return result;
    }

    @isTest
    static void testDiscountApplied() {
        Map<String, Id> ids = createTestCustomerAndFigure(100);
        Id customerId = ids.get('customerId');
        Id figureId = ids.get('figureId');

        List<Order__c> oldOrders = new List<Order__c>();
        for (Integer i = 0; i < 2; i++) {
            oldOrders.add(new Order__c(
                Customer__c = customerId,
                Figure__c = figureId,
                Quantity__c = 50,
                Order_Date__c = Date.today().addDays(-10)
            ));
        }
        insert oldOrders;

        Order__c newOrder = new Order__c(
            Customer__c = customerId,
            Figure__c = figureId,
            Quantity__c = 10,
            Order_Date__c = Date.today()
        );

        Test.startTest();
        insert newOrder;
        Test.stopTest();

        newOrder = [SELECT Total_Price__c FROM Order__c WHERE Id = :newOrder.Id];
        System.assertEquals(900, newOrder.Total_Price__c, 'Expected 10% discount (100 * 10 * 0.9)');
    }

    @isTest
    static void testNoDiscountApplied() {
        Map<String, Id> ids = createTestCustomerAndFigure(200);
        Id customerId = ids.get('customerId');
        Id figureId = ids.get('figureId');

        insert new Order__c(
            Customer__c = customerId,
            Figure__c = figureId,
            Quantity__c = 50,
            Order_Date__c = Date.today().addDays(-5)
        );

        Order__c newOrder = new Order__c(
            Customer__c = customerId,
            Figure__c = figureId,
            Quantity__c = 20,
            Order_Date__c = Date.today()
        );

        Test.startTest();
        insert newOrder;
        Test.stopTest();

        newOrder = [SELECT Total_Price__c FROM Order__c WHERE Id = :newOrder.Id];
        System.assertEquals(4000, newOrder.Total_Price__c, 'Expected full price');
    }
}