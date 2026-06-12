options obs=100;

/* Mock AIRLINES table */
data work.AIRLINES;
  length carrier $2 name $50;
  infile datalines dsd;
  input carrier $ name $;
  datalines;
AA,American Airlines Inc.
B6,JetBlue Airways
DL,Delta Air Lines Inc.
EV,ExpressJet Airlines Inc.
MQ,Envoy Air
UA,United Air Lines Inc.
US,US Airways Inc.
VX,Virgin America
WN,Southwest Airlines Co.
9E,Endeavor Air Inc.
;
run;

/* Mock FLIGHTS table with delay data */
data work.FLIGHTS;
  length carrier $2 origin $3 dest $3 tailnum $8;
  infile datalines dsd;
  input carrier $ origin $ dest $ tailnum $ month day hour flight distance dep_delay arr_delay time_hour:datetime.;
  datalines;
AA,JFK,LAX,N338AA,1,1,8,1,2475,14,13,2013-01-01T08:00:00
AA,JFK,LAX,N335AA,1,1,12,3,2475,5,8,2013-01-01T12:00:00
AA,JFK,LAX,N327AA,1,2,8,1,2475,-1,-5,2013-01-02T08:00:00
AA,LGA,ORD,N3BAAA,1,1,8,301,733,22,12,2013-01-01T08:00:00
AA,LGA,ORD,N3CHAA,1,2,8,301,733,-5,-3,2013-01-02T08:00:00
B6,JFK,BOS,N595JB,1,1,6,507,187,3,9,2013-01-01T06:00:00
B6,JFK,BOS,N571JB,1,1,10,509,187,-4,-3,2013-01-01T10:00:00
B6,JFK,FLL,N590JB,1,2,6,507,1069,10,5,2013-01-02T06:00:00
DL,JFK,ATL,N712TW,1,1,7,461,760,5,10,2013-01-01T07:00:00
DL,JFK,ATL,N734TW,1,2,7,461,760,-2,3,2013-01-02T07:00:00
DL,LGA,ATL,N318US,1,1,9,1021,762,9,15,2013-01-01T09:00:00
UA,EWR,LAX,N29129,1,1,9,97,2454,4,-1,2013-01-01T09:00:00
UA,EWR,ORD,N57855,1,1,10,1544,719,2,3,2013-01-01T10:00:00
WN,EWR,HOU,N424WN,1,1,10,4117,1411,8,6,2013-01-01T10:00:00
MQ,LGA,ORD,N737MQ,1,1,8,3786,733,15,20,2013-01-01T08:00:00
;
run;
