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
UA,United Air Lines Inc.
WN,Southwest Airlines Co.
;
run;

/* Mock FLIGHTS table */
data work.FLIGHTS;
  length carrier $2 origin $3 dest $3 tailnum $8;
  infile datalines dsd;
  input carrier $ origin $ dest $ tailnum $ distance dep_delay arr_delay;
  datalines;
AA,JFK,LAX,N338AA,2475,14,13
AA,JFK,LAX,N335AA,2475,5,8
AA,JFK,LAX,N327AA,2475,-1,-5
AA,LGA,ORD,N3BAAA,733,22,12
AA,LGA,ORD,N3CHAA,733,-5,-3
B6,JFK,BOS,N595JB,187,3,9
B6,JFK,BOS,N571JB,187,-4,-3
B6,JFK,FLL,N590JB,1069,10,5
DL,JFK,ATL,N712TW,760,5,10
DL,JFK,ATL,N734TW,760,-2,3
DL,LGA,ATL,N318US,762,9,15
UA,EWR,LAX,N29129,2454,4,-1
UA,EWR,ORD,N57855,719,2,3
WN,EWR,HOU,N424WN,1411,8,6
;
run;
