options obs=100;

/* Mock AIRPORTS table */
data work.AIRPORTS;
  length faa $3 name $50;
  infile datalines dsd;
  input faa $ name $;
  datalines;
JFK,John F Kennedy Intl
LGA,La Guardia
EWR,Newark Liberty Intl
;
run;

/* Mock AIRLINES table */
data work.AIRLINES;
  length carrier $2 name $50;
  infile datalines dsd;
  input carrier $ name $;
  datalines;
AA,American Airlines Inc.
B6,JetBlue Airways
DL,Delta Air Lines Inc.
UA,United Air Lines Inc.
WN,Southwest Airlines Co.
;
run;

/* Mock FLIGHTS table */
data work.FLIGHTS;
  length carrier $2 origin $3 dest $3;
  infile datalines dsd;
  input carrier $ origin $ dest $ month day hour flight dep_delay arr_delay;
  datalines;
AA,JFK,LAX,1,1,8,1,14,13
AA,JFK,LAX,1,1,12,3,5,8
AA,LGA,ORD,1,1,8,301,22,12
AA,LGA,ORD,1,2,8,301,-5,-3
B6,JFK,BOS,1,1,6,507,3,9
B6,JFK,BOS,1,1,10,509,-4,-3
DL,JFK,ATL,1,1,7,461,5,10
DL,JFK,ATL,1,2,7,461,-2,3
DL,LGA,ATL,1,1,9,1021,9,15
UA,EWR,LAX,1,1,9,97,4,-1
UA,EWR,ORD,2,1,10,1544,2,3
WN,EWR,HOU,2,1,10,4117,8,6
AA,JFK,LAX,2,2,8,1,20,18
B6,JFK,FLL,2,2,6,507,10,5
DL,LGA,ATL,2,2,9,1021,15,12
;
run;
