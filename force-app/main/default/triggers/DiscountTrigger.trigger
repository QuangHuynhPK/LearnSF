trigger DiscountTrigger on Order__c (before insert) {
    DiscountCalculator.applyDiscount(Trigger.new);
}