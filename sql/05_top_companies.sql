-- Q4: Which companies have the most trips?
SELECT
  company,
  SUM(trips) AS trips,
  ROUND(SUM(total_fare) / SUM(trips), 2) AS avg_fare,
  ROUND(SUM(total_fare) / SUM(total_miles), 2) AS fare_per_mile
FROM `YOUR_PROJECT_ID.chicago_taxi.taxi_summary`
GROUP BY company
ORDER BY trips DESC
LIMIT 10;