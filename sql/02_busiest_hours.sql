-- Q1: Which days and hours are busiest?
SELECT
  day_name,
  trip_hour,
  SUM(trips) AS trips,
  ROUND(SUM(total_fare) / SUM(trips), 2) AS avg_fare
FROM `YOUR_PROJECT_ID.chicago_taxi.taxi_summary`
GROUP BY day_name, trip_hour
ORDER BY trips DESC
LIMIT 10;