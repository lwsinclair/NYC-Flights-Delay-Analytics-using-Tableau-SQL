/* Evaluating the delays for the different airlines */
/* From Group9_NYC_SQL.sas — uses mock AIRLINES and FLIGHTS tables */

PROC SQL;

CREATE TABLE work.airlines_delay as
	SELECT a.carrier as CarrierName, a.name as Airlines,
	       avg(f.dep_delay) as DepartureDelay,
		   avg(f.arr_delay) as ArrivalDelay,
		   avg(f.dep_delay) + avg(f.arr_delay) as TotalDelay
	FROM work.AIRLINES as a
	INNER JOIN work.FLIGHTS as f ON a.carrier = f.carrier
	GROUP BY a.carrier, a.name
	ORDER BY TotalDelay DESC;

QUIT;

PROC PRINT data=work.airlines_delay;
  title "NYC Flights - Average Delay by Airline";
RUN;
