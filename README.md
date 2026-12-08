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

## Helpful Queries

### Get Stations and their Location

Fetches all stations and their coordinates, can filter specify stations by coordiate range.

```
# SQL query here
```

### Get Stations, their location, and traffic levels

Fetches all stations and their coordinates, can filter specify stations by coordiate range, date range, and traffic threshold.

```
# SQL query here
```

### Get Rides

Fetch rides' info including the bike type, data/time, start and end station, and rider type. Can also filter by all of those categories.

```
# SQL query here
```

### Aggregate Ride by Data

Aggregate bike traffic by time range and return the quanties. Can filter by every attribute as before.

```
# SQL query here
```

### Compare Gender Ridership (Pre 2020 only)

Compare ridership by gender. Can filter by every attribute as before.

```
# SQL query here
```

