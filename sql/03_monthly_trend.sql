-- Q2: How did COVID change demand? (monthly trend)
SELECT
  DATE_TRUNC(trip_date, MONTH) AS month,
  SUM(trips) AS trips,
  ROUND(SUM(total_revenue)) AS revenue
FROM `YOUR_PROJECT_ID.chicago_taxi.taxi_summary`
GROUP BY month
ORDER BY month;