CREATE OR REPLACE TABLE `YOUR_PROJECT_ID.chicago_taxi.taxi_summary` AS
SELECT
  DATE(trip_start_timestamp)                         AS trip_date,
  EXTRACT(HOUR FROM trip_start_timestamp)            AS trip_hour,
  EXTRACT(DAYOFWEEK FROM trip_start_timestamp)       AS dow_num,       -- 1 = Sunday
  FORMAT_DATE('%A', DATE(trip_start_timestamp))      AS day_name,
  IFNULL(payment_type, 'Unknown')                    AS payment_type,
  IFNULL(company, 'Unknown')                         AS company,
  COUNT(*)                                           AS trips,
  SUM(fare)                                          AS total_fare,
  SUM(tips)                                          AS total_tips,
  SUM(trip_total)                                    AS total_revenue,
  SUM(trip_miles)                                    AS total_miles,
  SUM(trip_seconds)                                  AS total_seconds
FROM `bigquery-public-data.chicago_taxi_trips.taxi_trips`
WHERE trip_start_timestamp >= '2019-01-01'
  AND trip_start_timestamp <  '2023-01-01'
  AND fare > 0                          -- remove zero or negative fares
  AND trip_miles > 0 AND trip_miles < 100
  AND trip_seconds BETWEEN 60 AND 10800 -- 1 minute to 3 hours
GROUP BY trip_date, trip_hour, dow_num, day_name, payment_type, company;