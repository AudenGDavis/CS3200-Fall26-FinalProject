-- Fetch most recient station locations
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

-- fetch station traffic for 2024
SELECT
  s.station_id,
  s.station_name,
  COUNT(*) AS ride_count
FROM station AS s
JOIN (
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
  ON station_traffic.station_id = s.station_id
GROUP BY s.station_id, s.station_name
ORDER BY ride_count DESC, s.station_name;

-- compare gender ridership before 2020
SELECT
  r.gender,
  COUNT(*) AS ride_count
FROM ride AS r
WHERE r.start_time < '2020-01-01'
GROUP BY r.gender
ORDER BY ride_count DESC;

-- compare age ridership before 2020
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

-- find most popular routes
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

-- compare usage by hour and rider type
SELECT
  HOUR(r.start_time) AS start_hour,
  rt.rider_type_name,
  COUNT(*) AS ride_count
FROM ride AS r
JOIN riderType AS rt
  ON rt.rider_type_id = r.rider_type_id
GROUP BY HOUR(r.start_time), rt.rider_type_name
ORDER BY start_hour, ride_count DESC;
