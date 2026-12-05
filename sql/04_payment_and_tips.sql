-- Q3: Payment types and tip rate.
-- Note: cash tips are not recorded, so use the credit card tip rate.
SELECT
  payment_type,
  SUM(trips) AS trips,
  ROUND(SUM(trips) * 100 / SUM(SUM(trips)) OVER (), 1) AS pct_of_trips,
  ROUND(SUM(total_tips) * 100 / SUM(total_fare), 1) AS tip_pct_of_fare
FROM `YOUR_PROJECT_ID.chicago_taxi.taxi_summary`
GROUP BY payment_type
ORDER BY trips DESC;