/* Evaluating the delays depending on the destination airports and distances */
/* From Group9_NYC_SQL.sas — uses mock AIRLINES and FLIGHTS tables */

PROC SQL;

CREATE TABLE work.destination_delay as
	SELECT DISTINCT a.carrier as CarrierName, a.name as Airlines,
	                f.origin as OriginAirport, f.dest as DestinationAirport,
	                f.distance as TravelDistance,
	                sum(f.dep_delay) as DepartureDelay,
		   			sum(f.arr_delay) as ArrivalDelay,
		   			sum(f.dep_delay) + sum(f.arr_delay) as TotalDelay
	FROM work.AIRLINES as a
	INNER JOIN work.FLIGHTS as f ON a.carrier = f.carrier
	GROUP BY a.carrier, a.name, f.origin, f.dest
	ORDER BY ArrivalDelay DESC;

QUIT;

PROC PRINT data=work.destination_delay;
  title "NYC Flights - Delay by Route and Distance";
RUN;
