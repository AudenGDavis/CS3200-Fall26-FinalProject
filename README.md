# CS3200 - Final Project

 The purpose of this project is to analyze the public Bluebikes dataset containing tens of millions of rides dating back to 2011.Using SQL and the MySQL workbench, we will:
 - clean and process the data
 - build the database and store complex relationships
 - query the results and relations
 - display the results in a helpfil visualization to analyze

 ## The Data

Ride data is published as CSV files inside ZIP archives. `*` marks fields added; struck-through fields were removed from the preceding format.

### 2011–2014 · Legacy trip format

<table>
<tr>
<td valign="top"><ul>
<li>Duration</li>
<li>Start date</li>
<li>End date</li>
<li>Start station number</li>
<li>Start station name</li>
<li>End station number</li>
</ul></td>
<td valign="top"><ul>
<li>End station name</li>
<li>Bike number</li>
<li>Member type</li>
<li>Zip code</li>
<li>Gender</li>
</ul></td>
</tr>
</table>

### 2015–April 2020 · Station-coordinate trip format
Applies to 2015–2019 and January–April 2020.

<table>
<tr>
<td valign="top"><ul>
<li>tripduration</li>
<li>starttime</li>
<li>stoptime</li>
<li>start station id</li>
<li>start station name</li>
<li>end station id</li>
<li>end station name</li>
<li>bikeid</li>
</ul></td>
<td valign="top"><ul>
<li>usertype</li>
<li>gender</li>
<li><del>zip code</del></li>
<li>end station latitude*</li>
<li>end station longitude*</li>
<li>start station latitude*</li>
<li>start station longitude*</li>
<li>birth year*</li>
</ul></td>
</tr>
</table>

### May 2020–March 2023 · Postal-code trip format
Applies to May–December 2020, all of 2021–2022, and January–March 2023.

<table>
<tr>
<td valign="top"><ul>
<li>tripduration</li>
<li>starttime</li>
<li>stoptime</li>
<li>start station id</li>
<li>start station name</li>
<li>start station latitude</li>
<li>start station longitude</li>
<li>end station id</li>
</ul></td>
<td valign="top"><ul>
<li>end station name</li>
<li>end station latitude</li>
<li>end station longitude</li>
<li>bikeid</li>
<li>usertype</li>
<li><del>birth year</del></li>
<li><del>gender</del></li>
<li>postal code*</li>
</ul></td>
</tr>
</table>

### April 2023–2024 · Modern ride format
Applies to April–December 2023 and every available month in 2024. New rideable type added for new Ebike rollout.

<table>
<tr>
<td valign="top"><ul>
<li>started_at</li>
<li>ended_at</li>
<li>start_station_name</li>
<li>start_station_id</li>
<li>end_station_name</li>
<li>end_station_id</li>
<li>start_lat</li>
<li>start_lng</li>
<li>end_lat</li>
</ul></td>
<td valign="top"><ul>
<li>end_lng</li>
<li>member_casual</li>
<li><del>tripduration</del></li>
<li><del>bikeid</del></li>
<li><del>usertype</del></li>
<li><del>postal code</del></li>
<li>ride_id*</li>
<li>rideable_type*</li>
</ul></td>
</tr>
</table>

## Data Processing

Because of the varying format of the data, it is important to pre-process the data in python rather than deal with it in SQL scripts. To process this, the data is fed through a python script that standardizes column names and outputs the csv's with in /data_processed.

- **start_station:** a.k.a `Start station name`, `start station name`, `"start station name"`, `start_station_name`, `"start_station_name"`
- **start_time:** a.k.a `Start date`, `starttime`, `"starttime"`, `started_at`, `"started_at"`
- **start_longitude:** a.k.a `start station longitude`, `"start station longitude"`, `start_lng`, `"start_lng"`
- **start_latitude:** a.k.a `start station latitude`, `"start station latitude"`, `start_lat`, `"start_lat"`
- **end_station:** a.k.a `End station name`, `end station name`, `"end station name"`, `end_station_name`, `"end_station_name"`
- **end_time:** a.k.a `End date`, `stoptime`, `"stoptime"`, `ended_at`, `"ended_at"`
- **end_longitude:** a.k.a `end station longitude`, `"end station longitude"`, `end_lng`, `"end_lng"`
- **end_latitude:** a.k.a `end station latitude`, `"end station latitude"`, `end_lat`, `"end_lat"`
- **member_status:** a.k.a `Member type`, `usertype`, `"usertype"`, `member_casual`, `"member_casual"`
- **bike_type:** a.k.a `rideable_type`, `"rideable_type"`
- **gender (nullable):** a.k.a `Gender`, `gender`, `"gender"`
- **zip_code (nullable):** a.k.a `Zip code`, `postal code`, `"postal code"`
- **birth_year (nullable):** a.k.a `birth year`, `"birth year"`
- **bike_id (nullable):** a.k.a `Bike number`, `bikeid`, `"bikeid"`

Gender values are written as `male` or `female`; source values `0`, `NULL`, `\N`, and blanks are written as blank. `NULL` and `\N` values in other retained attributes are also written as blank.

Only the attributes listed above are retained. Other fields, such as station IDs and trip duration, are dropped because they are not used in the database.


The `./process` shell script wraps `process_data.py` and accepts one or more `.csv` files or directories, recursively searching directories for CSV files. All files are output to `./data_processed` with no subfolders. Processed filenames are prefixed with `processed_`.


```
$ ./process file1.csv

$ ./process file1.csv file2.csv file3.csv

$ ./process data_directory
```

To load the processed CSVs in MySQL Workbench, run [database_setup.sql](./mySql/database_setup.sql) first, then execute the entire [database_load_data.sql](./mySql/database_load_data.sql) file with `LOAD DATA LOCAL INFILE` enabled. It imports the listed CSVs and calls a stored procedure to populate the tables. Unnamed station endpoints are assigned an `Unknown station` placeholder. The file list covers the CSVs currently in `data_processed`; update it if that set changes.


## Helpful Queries

**the following qeuries used the data sample from data_test*

### 1. Fetch Most Recent Station Locations

Reports each station's most recent known latitude and longitude.

```sql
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
```

#### Results

| station_id | station_name | latitude | longitude | moved_as_of |
|---|---|---|---|---|
| 1 | 1200 Beacon St | 42.344050 | -71.115112 | 2026-07-18 13:11:35 |
| 2 | 125 Cambridgepark Dr | 42.395857 | -71.145108 | 2026-07-08 19:08:55 |
| 3 | 160 Arsenal | 42.364664 | -71.175694 | 2023-06-18 09:44:47 |
| 4 | 160 Arsenal St | 42.364664 | -71.175694 | 2024-11-02 15:30:43 |
| 5 | 175 N Harvard St | 42.364475 | -71.128408 | 2024-07-06 20:39:10 |
| 6 | 18 Dorrance Warehouse | 42.387151 | -71.075978 | 2015-04-01 08:51:39 |
| 7 | 191 Beacon St | 42.380378 | -71.108871 | 2025-09-08 12:51:52 |
| 8 | 2 Hummingbird Lane at Olmsted Green | 42.288870 | -71.095003 | 2023-08-25 02:43:17 |
| 9 | 30 Dane St | 42.380947 | -71.103978 | 2025-11-29 09:39:31 |
| 10 | 300 Summer St | 42.349784 | -71.048935 | 2025-03-22 17:59:45 |
| ...|

### 2. Fetch Station Traffic for 2024

Fetch station names and the number of rides starting or ending at each station during 2024.

```sql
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
```

#### Results

| station_id | station_name | ride_count |
|---|---|---|
| 481 | Nashua Street at Red Auerbach Way | 67 |
| 44 | Ames St at Main St | 59 |
| 247 | Davis Square | 49 |
| 208 | Commonwealth Ave at Agganis Way | 48 |
| 700 | Washington St at Rutland St | 43 |
| 395 | Kendall T | 41 |
| 453 | Maverick St at Massport Path | 41 |
| 419 | Longwood Ave at Binney St | 40 |
| 593 | South Station - 700 Atlantic Ave | 38 |
| 458 | Medford Sq - Riverside Ave at River St | 36 |
| ...|

### 3. Compare Gender Ridership Before 2020

Compare male and female ridership

```sql
SELECT
  r.gender,
  COUNT(*) AS ride_count
FROM ride AS r
WHERE r.start_time < '2020-01-01'
GROUP BY r.gender
ORDER BY ride_count DESC;
```

#### Results

| gender | ride_count |
|---|---|
| male | 4300 |
| female | 1132 |
| NULL | 904 |

### 4. Compare Age Ridership Before 2020

Compare different aged riders during 2019.

```sql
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
```

#### Results

| age_range | ride_count |
|---|---|
| Other | 2 |
| 18-24 | 260 |
| 25-34 | 498 |
| 35-44 | 139 |
| 45-54 | 219 |
| 55-64 | 64 |
| 65+ | 6 |

### 5. Find the Most Popular Routes

Reports the busiest start-and-end station pairs, useful for identifying common travel corridors.

```sql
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
```

##### Results

| start_station | end_station | ride_count | average_minutes |
|---|---|---|---|
| Teele Square | Davis Square | 37 | 3.3 |
| Pier 4 Blvd at Autumn Ln | South Station - 700 Atlantic Ave | 36 | 6.5 |
| Porter Square Station | One Kendall Square at Hampshire St / Portland St | 30 | 12.9 |
| MIT at Mass Ave / Amherst St | MIT Pacific St at Purrington St | 23 | 4.3 |
| Back Bay T Stop - Dartmouth St at Stuart St | Washington St at Rutland St | 22 | 6.1 |
| Ames St at Main St | Central Square at Mass Ave / Essex St | 21 | 7.4 |
| MIT at Mass Ave / Amherst St | Beacon St at Massachusetts Ave | 21 | 6.3 |
| Linear Park - Mass. Ave. at Cameron Ave. | Davis Square | 20 | 2.7 |
| Commonwealth Ave at Agganis Way | 700 Commonwealth Ave. | 20 | 6.8 |
| One Kendall Square at Hampshire St / Portland St | Ames St at Main St | 19 | 3.4 |
| ... |

### 6. Compare Usage by Hour and Rider Type

Shows how member and casual ridership varies by hour of the day.

```sql
SELECT
  HOUR(r.start_time) AS start_hour,
  rt.rider_type_name,
  COUNT(*) AS ride_count
FROM ride AS r
JOIN riderType AS rt
  ON rt.rider_type_id = r.rider_type_id
GROUP BY HOUR(r.start_time), rt.rider_type_name
ORDER BY start_hour, ride_count DESC;
```

##### Results

| start_hour | rider_type_name | ride_count |
|---|---|---|
| 0 | Subscriber | 3655 |
| 0 | Customer | 1349 |
| 0 | member | 24 |
| 0 | casual | 10 |
| 1 | Subscriber | 896 |
| 1 | Customer | 356 |
| 1 | member | 15 |
| 1 | casual | 15 |
| 2 | Subscriber | 325 |
| 2 | Customer | 97 |
| ... |

### 7. Rank Station Traffic for 2024

Combines starting and ending rides, totals traffic per station, joins station names, and ranks stations by 2024 activity.

```sql
WITH station_traffic AS (
  SELECT start_station_id AS station_id
  FROM ride
  WHERE start_time >= '2024-01-01'
    AND start_time < '2025-01-01'

  UNION ALL

  SELECT end_station_id AS station_id
  FROM ride
  WHERE end_time >= '2024-01-01'
    AND end_time < '2025-01-01'
),
traffic_totals AS (
  SELECT station_id, COUNT(*) AS ride_count
  FROM station_traffic
  GROUP BY station_id
),
ranked_stations AS (
  SELECT
    s.station_id,
    s.station_name,
    t.ride_count,
    DENSE_RANK() OVER (ORDER BY t.ride_count DESC) AS traffic_rank
  FROM traffic_totals AS t
  JOIN station AS s
    ON s.station_id = t.station_id
)
SELECT station_id, station_name, ride_count, traffic_rank
FROM ranked_stations
ORDER BY traffic_rank, station_name;
```

##### Results

| station_id | station_name | ride_count | traffic_rank |
|---|---|---|---|
| 481 | Nashua Street at Red Auerbach Way | 67 | 1 |
| 44 | Ames St at Main St | 59 | 2 |
| 247 | Davis Square | 49 | 3 |
| 208 | Commonwealth Ave at Agganis Way | 48 | 4 |
| 700 | Washington St at Rutland St | 43 | 5 |
| 395 | Kendall T | 41 | 6 |
| 453 | Maverick St at Massport Path | 41 | 6 |
| 419 | Longwood Ave at Binney St | 40 | 7 |
| 593 | South Station - 700 Atlantic Ave | 38 | 8 |
| 458 | Medford Sq - Riverside Ave at River St | 36 | 9 |
| ... |

### 8. Find Bike Types with Above-Average Ride Duration

Joins ride, bike, and bike type records, calculates the average ride duration for each bike type, and compares it with the database-wide average.

```sql
SELECT
  bt.bike_type_name,
  COUNT(*) AS ride_count,
  ROUND(AVG(TIMESTAMPDIFF(MINUTE, r.start_time, r.end_time)), 1) AS average_minutes
FROM ride AS r
JOIN bike AS b
  ON b.bike_id = r.bike_id
JOIN bikeType AS bt
  ON bt.bike_type_id = r.bike_type_id
WHERE r.end_time >= r.start_time
GROUP BY bt.bike_type_id, bt.bike_type_name
HAVING AVG(TIMESTAMPDIFF(MINUTE, r.start_time, r.end_time)) > (
  SELECT AVG(TIMESTAMPDIFF(MINUTE, start_time, end_time))
  FROM ride
  WHERE end_time >= start_time
)
ORDER BY average_minutes DESC;
```

##### Results

| bike_type_name | ride_count | average_minutes |
|---|---|---|
| unknown | 10081 | 100.2 |

### 9. Compare Monthly Rider-Type Distribution

Uses monthly aggregation and window functions to show each rider type's ride count and percentage of all rides for that month.

```sql
WITH monthly_totals AS (
  SELECT
    DATE_FORMAT(r.start_time, '%Y-%m') AS ride_month,
    r.rider_type_id,
    COUNT(*) AS ride_count
  FROM ride AS r
  WHERE r.start_time >= '2024-01-01'
    AND r.start_time < '2025-01-01'
  GROUP BY DATE_FORMAT(r.start_time, '%Y-%m'), r.rider_type_id
)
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
FROM monthly_totals AS m
JOIN riderType AS rt
  ON rt.rider_type_id = m.rider_type_id
ORDER BY m.ride_month, percent_of_month DESC;
```

##### Results

| ride_month | rider_type_name | ride_count | monthly_ride_count | percent_of_month |
|---|---|---|---|---|
| 2024-01 | member | 89 | 99 | 89.9 |
| 2024-01 | casual | 10 | 99 | 10.1 |
| 2024-02 | member | 79 | 99 | 79.8 |
| 2024-02 | casual | 20 | 99 | 20.2 |
| 2024-03 | member | 86 | 99 | 86.9 |
| 2024-03 | casual | 13 | 99 | 13.1 |
| 2024-04 | member | 62 | 99 | 62.6 |
| 2024-04 | casual | 37 | 99 | 37.4 |
| 2024-05 | member | 76 | 99 | 76.8 |
| 2024-05 | casual | 23 | 99 | 23.2 |
| ... |