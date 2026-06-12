/* Changes in delays over time (Month, Day and Hour) */
/* From Group9_NYC_SQL.sas — uses mock AIRPORTS, AIRLINES and FLIGHTS tables */

PROC SQL;

CREATE TABLE work.delay_over_time as
SELECT ap.name as AirportName, a.carrier as CarrierName, a.name as AirlinesName,
       f.month as Month, f.day as Day, f.hour as Hour,
	   count(f.flight) as No_Of_Flights,
	   avg(f.dep_delay) as DepartureDelay,
	   avg(f.arr_delay) as ArrivalDelay,
	   avg(f.dep_delay) + avg(f.arr_delay) as AverageDelay
FROM work.AIRPORTS as ap
INNER JOIN work.FLIGHTS as f ON ap.faa = f.origin
INNER JOIN work.AIRLINES as a ON a.carrier = f.carrier
GROUP BY ap.name, a.carrier, a.name, f.month, f.day, f.hour
ORDER BY ap.name ASC, f.month ASC;

QUIT;

PROC PRINT data=work.delay_over_time;
  title "NYC Flights - Average Delay Over Time by Airport";
RUN;
