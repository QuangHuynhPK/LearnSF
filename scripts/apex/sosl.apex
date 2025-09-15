List<List<SObject>> search1 = [FIND 'Naruto' IN ALL FIELDS RETURNING Figure__c(Id, Name), Anime__c(Id, Name)];
System.debug('Figures search1 found: ' + search1[0]);
System.debug('Animes search1 found: ' + search1[1]);

List<List<SObject>> search2 = [FIND {'Naruto OR Luffy'} IN ALL FIELDS RETURNING Figure__c(Id, Name), Anime__c(Id, Name)];
System.debug('Figures search2 found: ' + search2[0]);
System.debug('Animes search2 found: ' + search2[1]);

List<List<SObject>> search3 = [FIND 'Naruto' IN ALL FIELDS RETURNING Figure__c(Id, Name, Price__c WHERE Price__c > 50)];
System.debug('Figures search3 found: ' + search3[0]);

List<List<SObject>> search4 = [FIND 'Naruto' IN ALL FIELDS RETURNING Figure__c(Id, Name LIMIT 5), Anime__c(Id, Name LIMIT 2)];
System.debug('Figures search4 found: ' + search4[0]);
System.debug('Animes search4 found: ' + search4[1]);

public static List<Figure__c> findFiguresByKeyword(String keyword) {
    List<List<SObject>> searchResult = [FIND :keyword IN ALL FIELDS RETURNING Figure__c(Id, Name, Price__c)];
    System.debug('Figures search5 found: ' + searchResult[0]);
    return (List<Figure__c>)searchResult[0];
}
findFiguresByKeyword('Kakashi');

List<List<SObject>> search6 = [FIND 'Naruto' IN ALL FIELDS 
    RETURNING 
        Figure__c(Id, Name, Price__c), 
        Anime__c(Id, Name),
        Customer(Id, Name)
];
System.debug('Figures search6 found: ' + search6[0]);
System.debug('Animes search6 found: ' + search6[1]);
System.debug('Customer search6 found: ' + search6[2]);

List<List<SObject>> search7 = [FIND 'Naruto*' IN NameFields RETURNING Figure__c(Id, Name), Anime__c(Id, Name)];
System.debug('Figures search7 found: ' + search7[0]);
System.debug('Animes search7 found: ' + search7[1]);

List<List<SObject>> search8 = [FIND 'Naruto' IN Name, Description__c RETURNING Figure__c(Id, Name), Anime__c(Id, Name)];
System.debug('Figures search8 found: ' + search8[0]);
System.debug('Animes search8 found: ' + search8[1]);

List<List<SObject>> search9 = [FIND {'Naruto AND Luffy'} IN ALL FIELDS RETURNING Figure__c(Id, Name), Anime__c(Id, Name)];
System.debug('Figures search9 found: ' + search9[0]);
System.debug('Animes search9 found: ' + search9[1]);

String keyword = 'Naruto';
List<List<SObject>> search10 = [FIND :keyword IN ALL FIELDS RETURNING Figure__c(Id, Name), Anime__c(Id, Name)];
System.debug('Figures search10 found: ' + search10[0]);
System.debug('Animes search10 found: ' + search10[1]);

List<List<SObject>> search11 = [FIND 'Naruto' IN ALL FIELDS RETURNING Figure__c(Id, Name, Price__c), Anime__c(Id, Name)];
List<Figure__c> figures = (List<Figure__c>)search11[0];
List<Anime__c> animes = (List<Anime__c>)search11[1];
Decimal totalPrice = 0;
for(Figure__c f : figures) {
    totalPrice += f.Price__c != null ? f.Price__c : 0;
}
System.debug('Sum search11 found': ' + totalPrice);


List<List<SObject>> search12 = [FIND {'Naruto OR Luffy OR Sasuke'} IN ALL FIELDS 
    RETURNING 
        Figure__c(Id, Name, Price__c LIMIT 10), 
        Anime__c(Id, Name)
];
System.debug('Figures search12 found: ' + search12[0]);
System.debug('Animes search12 found: ' + search12[1]);


List<List<SObject>> search13 = [FIND 'Naruto' IN ALL FIELDS 
    RETURNING 
        Figure__c(Id, Name, Price__c WHERE Price__c > 40 LIMIT 5), 
        Anime__c(Id, Name WHERE Name LIKE 'N%')
];
System.debug('Figures search13 found: ' + search13[0]);
System.debug('Animes search13 found: ' + search13[1]);


List<List<SObject>> search14 = [FIND 'Naruto*' IN ALL FIELDS RETURNING Figure__c(Id, Name)];
System.debug('Figures search14 found: ' + search14[0]);
