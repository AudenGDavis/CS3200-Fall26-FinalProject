USE blue_bike;

-- Query 1: What is the most recently added location for each station?
SELECT
  s.station_id,
  s.station_name,
  c.latitude,
  c.longitude,
  sc.moved_as_of
FROM station AS s
JOIN stationCoordinate AS sc
  ON sc.station_id = s.station_id
JOIN coordinate AS c
  ON c.coordinate_id = sc.coordinate_id
WHERE sc.moved_as_of = (
  SELECT MAX(moved_as_of)
  FROM stationCoordinate
  WHERE station_id = s.station_id
)
ORDER BY s.station_name;

-- Query 2: What does gender ridership look like before 2020?
SELECT
  r.gender,
  COUNT(*) AS ride_count
FROM ride AS r
WHERE r.start_time < '2020-01-01'
GROUP BY r.gender
ORDER BY ride_count DESC;

-- Query 3: How does age ridership compare in 2019?
SELECT
  CASE
    WHEN YEAR(r.start_time) - r.birth_year BETWEEN 18 AND 24 THEN '18-24'
    WHEN YEAR(r.start_time) - r.birth_year BETWEEN 25 AND 34 THEN '25-34'
    WHEN YEAR(r.start_time) - r.birth_year BETWEEN 35 AND 44 THEN '35-44'
    WHEN YEAR(r.start_time) - r.birth_year BETWEEN 45 AND 54 THEN '45-54'
    WHEN YEAR(r.start_time) - r.birth_year BETWEEN 55 AND 64 THEN '55-64'
    WHEN YEAR(r.start_time) - r.birth_year >= 65 THEN '65+'
    ELSE 'Other'
  END AS age_range,
  COUNT(*) AS ride_count
FROM ride AS r
WHERE r.start_time >= '2019-01-01'
  AND r.start_time < '2020-01-01'
  AND r.birth_year IS NOT NULL
GROUP BY age_range
ORDER BY MIN(YEAR(r.start_time) - r.birth_year);

-- Query 4: What are the 100 most popular routes?
SELECT
  start_station.station_name AS start_station,
  end_station.station_name AS end_station,
  COUNT(*) AS ride_count,
  ROUND(AVG(TIMESTAMPDIFF(MINUTE, r.start_time, r.end_time)), 1) AS average_minutes
FROM ride AS r
JOIN station AS start_station
  ON start_station.station_id = r.start_station_id
JOIN station AS end_station
  ON end_station.station_id = r.end_station_id
GROUP BY r.start_station_id, r.end_station_id,
         start_station.station_name, end_station.station_name
HAVING COUNT(*) >= 1
ORDER BY ride_count DESC
LIMIT 100;

-- Query 5: What is the usage by hour and rider type and how does it compare?
SELECT
  HOUR(r.start_time) AS start_hour,
  rt.rider_type_name,
  COUNT(*) AS ride_count
FROM ride AS r
JOIN riderType AS rt
  ON rt.rider_type_id = r.rider_type_id
GROUP BY HOUR(r.start_time), rt.rider_type_name
ORDER BY start_hour, ride_count DESC;

-- Query 6: What does ranked station traffic for 2024 look like?
SELECT
  s.station_id,
  s.station_name,
  traffic_totals.ride_count,
  DENSE_RANK() OVER (ORDER BY traffic_totals.ride_count DESC) AS traffic_rank
FROM (
  SELECT station_id, COUNT(*) AS ride_count
  FROM (
    SELECT start_station_id AS station_id
    FROM ride
    WHERE start_time >= '2024-01-01'
      AND start_time < '2025-01-01'

    UNION ALL

    SELECT end_station_id AS station_id
    FROM ride
    WHERE end_time >= '2024-01-01'
      AND end_time < '2025-01-01'
  ) AS station_traffic
  GROUP BY station_id
) AS traffic_totals
JOIN station AS s
  ON s.station_id = traffic_totals.station_id
ORDER BY traffic_rank, s.station_name;

-- Query 7: How many rides have above-average ride duration for each bike type?
SELECT
  bt.bike_type_name,
  COUNT(*) AS ride_count,
  SUM(TIMESTAMPDIFF(MINUTE, r.start_time, r.end_time) > overall.average_minutes)
    AS above_average_rides,
  ROUND(100 * SUM(TIMESTAMPDIFF(MINUTE, r.start_time, r.end_time) > overall.average_minutes)
    / COUNT(*), 1) AS pct_above_average,
  ROUND(AVG(TIMESTAMPDIFF(MINUTE, r.start_time, r.end_time)), 1) AS average_minutes,
  ROUND(overall.average_minutes, 1) AS overall_average_minutes
FROM ride AS r
JOIN bikeType AS bt
  ON bt.bike_type_id = r.bike_type_id
CROSS JOIN (
  SELECT AVG(TIMESTAMPDIFF(MINUTE, start_time, end_time)) AS average_minutes
  FROM ride
  WHERE end_time >= start_time
) AS overall
WHERE r.end_time >= r.start_time
GROUP BY bt.bike_type_id, bt.bike_type_name, overall.average_minutes
ORDER BY pct_above_average DESC;

-- Query 8: How does the rider-type distribution change each month?
SELECT
  m.ride_month,
  rt.rider_type_name,
  m.ride_count,
  SUM(m.ride_count) OVER (
    PARTITION BY m.ride_month
  ) AS monthly_ride_count,
  ROUND(
    100 * m.ride_count / SUM(m.ride_count) OVER (
      PARTITION BY m.ride_month
    ),
    1
  ) AS percent_of_month
FROM (
  SELECT
    DATE_FORMAT(r.start_time, '%Y-%m') AS ride_month,
    r.rider_type_id,
    COUNT(*) AS ride_count
  FROM ride AS r
  WHERE r.start_time >= '2024-01-01'
    AND r.start_time < '2025-01-01'
  GROUP BY DATE_FORMAT(r.start_time, '%Y-%m'), r.rider_type_id
) AS m
JOIN riderType AS rt
  ON rt.rider_type_id = m.rider_type_id
ORDER BY m.ride_month, percent_of_month DESC;
