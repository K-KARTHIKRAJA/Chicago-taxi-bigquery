-- Q5: Does fare per mile change by time of day?
SELECT
  trip_hour,
  ROUND(SUM(total_fare) / SUM(total_miles), 2) AS fare_per_mile,
  ROUND(SUM(total_seconds) / SUM(trips) / 60, 1) AS avg_minutes
FROM `YOUR_PROJECT_ID.chicago_taxi.taxi_summary`
GROUP BY trip_hour
ORDER BY trip_hour;