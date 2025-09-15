public with sharing class DiscountCalculator {
    public DiscountCalculator() {}

    public static void applyDiscount(List<Order__c> newOrders) {
       Set<Id> customerIds = new Set<Id>();
        for (Order__c o : newOrders) {
            if (o.Customer__c != null) {
                customerIds.add(o.Customer__c);
            }
        }
        if (customerIds.isEmpty()) return;

        Date startOfYear = Date.newInstance(Date.today().year(), 1, 1);
        Date today = Date.today();

        Map<Id, Decimal> customerYearlyQuantity = new Map<Id, Decimal>();

        AggregateResult[] groupedResults = [
            SELECT Customer__c, SUM(Quantity__c) totalQty
            FROM Order__c
            WHERE Customer__c IN :customerIds
            AND Order_Date__c >= :startOfYear
            AND Order_Date__c <= :today
            GROUP BY Customer__c
        ];

        for (AggregateResult ar : groupedResults) {
            Id custId = (Id) ar.get('Customer__c');
            Decimal totalQty = (Decimal) ar.get('totalQty');
            customerYearlyQuantity.put(custId, totalQty);
        }

        Set<Id> figureIds = new Set<Id>();
        for (Order__c o : newOrders) {
            if (o.Figure__c != null) {
                figureIds.add(o.Figure__c);
            }
        }
        Map<Id, Figure__c> figuresMap = new Map<Id, Figure__c>(
            [SELECT Id, Price__c FROM Figure__c WHERE Id IN :figureIds]
        );

        for (Order__c o : newOrders) {
            Decimal prevQty = customerYearlyQuantity.containsKey(o.Customer__c) ? customerYearlyQuantity.get(o.Customer__c) : 0;
            Integer currentQty = o.Quantity__c == null ? 0 : o.Quantity__c.intValue();
            Integer totalQtyAfterInsert = prevQty.intValue() + currentQty;

            Decimal price = (figuresMap.containsKey(o.Figure__c) && figuresMap.get(o.Figure__c).Price__c != null)
                ? figuresMap.get(o.Figure__c).Price__c
                : 0;

            Decimal totalPrice = price * currentQty;

            if (totalQtyAfterInsert > 100) {
                o.Total_Price__c = totalPrice * 0.9;
            } else {
                o.Total_Price__c = totalPrice;
            }
        }
    }
}