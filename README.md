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

### Fetch Most Recent Station Locations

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

### Fetch Station Traffic for 2024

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

### Get Rides with Example Filters

Fetch ride details for rides starting at station 1 and ending at station 2 in January 2024.

```sql
SELECT
  r.ride_id,
  r.start_time,
  r.end_time,
  start_station.station_name AS start_station,
  end_station.station_name AS end_station,
  bt.bike_type_name,
  rt.rider_type_name
FROM ride AS r
JOIN station AS start_station
  ON start_station.station_id = r.start_station_id
JOIN station AS end_station
  ON end_station.station_id = r.end_station_id
JOIN bikeType AS bt
  ON bt.bike_type_id = r.bike_type_id
JOIN riderType AS rt
  ON rt.rider_type_id = r.rider_type_id
WHERE r.start_station_id = 1
  AND r.end_station_id = 2
  AND r.start_time >= '2024-01-01'
  AND r.start_time < '2024-02-01'
ORDER BY r.start_time DESC;
```

### Compare Gender Ridership Before 2020

Compare male ridership across the example bike and rider types for rides starting at station 1 and ending at station 2.

```sql
SELECT
  r.gender,
  COUNT(*) AS ride_count
FROM ride AS r
WHERE r.start_time < '2020-01-01'
  AND r.gender = 'male'
  AND r.bike_type_id = 1
  AND r.rider_type_id = 1
  AND r.start_station_id = 1
  AND r.end_station_id = 2
GROUP BY r.gender
ORDER BY ride_count DESC;
```

### Compare Age Ridership Before 2020

Compare 25-34 year-old riders during 2019. This is an example age and date filter.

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
  AND YEAR(r.start_time) - r.birth_year BETWEEN 25 AND 34
GROUP BY age_range
ORDER BY MIN(YEAR(r.start_time) - r.birth_year);
```

### Find the Most Popular Routes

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

### Compare Usage by Hour and Rider Type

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
