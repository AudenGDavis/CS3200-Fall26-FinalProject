-- Run database_setup.sql first, then execute this entire file in MySQL Workbench.
-- Enable LOAD DATA LOCAL INFILE in the Workbench connection before running.
-- This file contains LOAD statements for the CSVs currently in ../data_processed.
-- Recreate the LOAD statements if that directory's file set changes.
-- Ride and station IDs are generated because the processed files do not contain them.
-- Older rides without a bike type are assigned the "unknown" bike type.
-- Missing station names use "Unknown station", or an unknown label with coordinates.
-- File imports run as Workbench statements; table population runs in a stored procedure.

SET GLOBAL local_infile = 1;

USE blue_bike;
DROP PROCEDURE IF EXISTS load_processed_data;

DROP TEMPORARY TABLE IF EXISTS load_station_coordinate_dim;
DROP TEMPORARY TABLE IF EXISTS load_station_coordinates;
DROP TEMPORARY TABLE IF EXISTS load_coordinate_dim;
DROP TEMPORARY TABLE IF EXISTS load_end_station_dim;
DROP TEMPORARY TABLE IF EXISTS load_station_dim;
DROP TEMPORARY TABLE IF EXISTS load_station_names;
DROP TEMPORARY TABLE IF EXISTS load_bike_dim;
DROP TEMPORARY TABLE IF EXISTS load_bike_type_dim;
DROP TEMPORARY TABLE IF EXISTS load_rider_type_dim;
DROP TEMPORARY TABLE IF EXISTS load_normalized_rides;
DROP TEMPORARY TABLE IF EXISTS ride_load_stage;

CREATE TEMPORARY TABLE ride_load_stage (
  load_row_id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  start_time LONGTEXT,
  end_time LONGTEXT,
  start_station LONGTEXT,
  start_latitude LONGTEXT,
  start_longitude LONGTEXT,
  end_station LONGTEXT,
  end_latitude LONGTEXT,
  end_longitude LONGTEXT,
  member_status LONGTEXT,
  bike_type LONGTEXT,
  gender LONGTEXT,
  zip_code LONGTEXT,
  birth_year LONGTEXT,
  bike_id LONGTEXT
) ENGINE=InnoDB;

LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201501-hubway-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201502-hubway-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201503-hubway-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201504-hubway-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201505-hubway-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201506-hubway-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201507-hubway-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201508-hubway-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201509-hubway-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201510-hubway-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201511-hubway-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201512-hubway-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201601-hubway-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201602-hubway-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201603-hubway-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201604-hubway-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201605-hubway-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201606-hubway-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201607-hubway-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201608-hubway-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201609-hubway-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201610-hubway-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201611-hubway-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201612-hubway-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201701-hubway-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201702-hubway-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201703-hubway-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201704-hubway-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201705-hubway-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201706-hubway-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201707-hubway-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201708-hubway-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201709-hubway-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201710-hubway-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201711-hubway-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201712-hubway-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201801_hubway_tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201802_hubway_tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201803_hubway_tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201804-hubway-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201805-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201806-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201807-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201808-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201809-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201810-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201811-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201812-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201901-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201902-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201903-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201904-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201905-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201906-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201907-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201908-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201909-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201910-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201911-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_201912-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202001-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202002-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202003-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202004-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, birth_year, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202005-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, zip_code);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202006-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, zip_code);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202007-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, zip_code);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202008-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, zip_code);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202009-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, zip_code);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202010-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, zip_code);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202011-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, zip_code);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202012-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, zip_code);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202101-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, zip_code);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202102-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, zip_code);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202103-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, zip_code);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202104-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, zip_code);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202105-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, zip_code);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202106-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, zip_code);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202107-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, zip_code);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202108-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, zip_code);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202109-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, zip_code);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202110-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, zip_code);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202111-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, zip_code);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202201-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, zip_code);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202202-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, zip_code);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202203-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, zip_code);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202204-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, zip_code);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202205-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, zip_code);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202206-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, zip_code);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202207-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, zip_code);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202208-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, zip_code);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202209-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, zip_code);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202210-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, zip_code);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202211-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, zip_code);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202212-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, zip_code);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202301-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, zip_code);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202302-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, zip_code);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202303-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, start_latitude, start_longitude, end_station, end_latitude, end_longitude, bike_id, member_status, zip_code);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202304-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (bike_type, start_time, end_time, start_station, end_station, start_latitude, start_longitude, end_latitude, end_longitude, member_status);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202305-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (bike_type, start_time, end_time, start_station, end_station, start_latitude, start_longitude, end_latitude, end_longitude, member_status);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202306-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (bike_type, start_time, end_time, start_station, end_station, start_latitude, start_longitude, end_latitude, end_longitude, member_status);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202307-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (bike_type, start_time, end_time, start_station, end_station, start_latitude, start_longitude, end_latitude, end_longitude, member_status);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202308-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (bike_type, start_time, end_time, start_station, end_station, start_latitude, start_longitude, end_latitude, end_longitude, member_status);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202309-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (bike_type, start_time, end_time, start_station, end_station, start_latitude, start_longitude, end_latitude, end_longitude, member_status);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202310-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (bike_type, start_time, end_time, start_station, end_station, start_latitude, start_longitude, end_latitude, end_longitude, member_status);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202311-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (bike_type, start_time, end_time, start_station, end_station, start_latitude, start_longitude, end_latitude, end_longitude, member_status);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202312-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (bike_type, start_time, end_time, start_station, end_station, start_latitude, start_longitude, end_latitude, end_longitude, member_status);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202401-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (bike_type, start_time, end_time, start_station, end_station, start_latitude, start_longitude, end_latitude, end_longitude, member_status);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202402-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (bike_type, start_time, end_time, start_station, end_station, start_latitude, start_longitude, end_latitude, end_longitude, member_status);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202403-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (bike_type, start_time, end_time, start_station, end_station, start_latitude, start_longitude, end_latitude, end_longitude, member_status);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202404-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (bike_type, start_time, end_time, start_station, end_station, start_latitude, start_longitude, end_latitude, end_longitude, member_status);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202405-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (bike_type, start_time, end_time, start_station, end_station, start_latitude, start_longitude, end_latitude, end_longitude, member_status);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202406-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (bike_type, start_time, end_time, start_station, end_station, start_latitude, start_longitude, end_latitude, end_longitude, member_status);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202407-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (bike_type, start_time, end_time, start_station, end_station, start_latitude, start_longitude, end_latitude, end_longitude, member_status);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202408-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (bike_type, start_time, end_time, start_station, end_station, start_latitude, start_longitude, end_latitude, end_longitude, member_status);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202409-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (bike_type, start_time, end_time, start_station, end_station, start_latitude, start_longitude, end_latitude, end_longitude, member_status);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202410-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (bike_type, start_time, end_time, start_station, end_station, start_latitude, start_longitude, end_latitude, end_longitude, member_status);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202411-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (bike_type, start_time, end_time, start_station, end_station, start_latitude, start_longitude, end_latitude, end_longitude, member_status);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202412-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (bike_type, start_time, end_time, start_station, end_station, start_latitude, start_longitude, end_latitude, end_longitude, member_status);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202501-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (bike_type, start_time, end_time, start_station, end_station, start_latitude, start_longitude, end_latitude, end_longitude, member_status);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202502-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (bike_type, start_time, end_time, start_station, end_station, start_latitude, start_longitude, end_latitude, end_longitude, member_status);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202503-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (bike_type, start_time, end_time, start_station, end_station, start_latitude, start_longitude, end_latitude, end_longitude, member_status);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202504-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (bike_type, start_time, end_time, start_station, end_station, start_latitude, start_longitude, end_latitude, end_longitude, member_status);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202505-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (bike_type, start_time, end_time, start_station, end_station, start_latitude, start_longitude, end_latitude, end_longitude, member_status);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202506-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (bike_type, start_time, end_time, start_station, end_station, start_latitude, start_longitude, end_latitude, end_longitude, member_status);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202507-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (bike_type, start_time, end_time, start_station, end_station, start_latitude, start_longitude, end_latitude, end_longitude, member_status);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202508-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (bike_type, start_time, end_time, start_station, end_station, start_latitude, start_longitude, end_latitude, end_longitude, member_status);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202509-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (bike_type, start_time, end_time, start_station, end_station, start_latitude, start_longitude, end_latitude, end_longitude, member_status);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202510-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (bike_type, start_time, end_time, start_station, end_station, start_latitude, start_longitude, end_latitude, end_longitude, member_status);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202511-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (bike_type, start_time, end_time, start_station, end_station, start_latitude, start_longitude, end_latitude, end_longitude, member_status);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202512-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (bike_type, start_time, end_time, start_station, end_station, start_latitude, start_longitude, end_latitude, end_longitude, member_status);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202601-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (bike_type, start_time, end_time, start_station, end_station, start_latitude, start_longitude, end_latitude, end_longitude, member_status);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202602-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (bike_type, start_time, end_time, start_station, end_station, start_latitude, start_longitude, end_latitude, end_longitude, member_status);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202603-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (bike_type, start_time, end_time, start_station, end_station, start_latitude, start_longitude, end_latitude, end_longitude, member_status);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202604-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (bike_type, start_time, end_time, start_station, end_station, start_latitude, start_longitude, end_latitude, end_longitude, member_status);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202605-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (bike_type, start_time, end_time, start_station, end_station, start_latitude, start_longitude, end_latitude, end_longitude, member_status);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202606-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (bike_type, start_time, end_time, start_station, end_station, start_latitude, start_longitude, end_latitude, end_longitude, member_status);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202607-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (bike_type, start_time, end_time, start_station, end_station, start_latitude, start_longitude, end_latitude, end_longitude, member_status);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202608-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (bike_type, start_time, end_time, start_station, end_station, start_latitude, start_longitude, end_latitude, end_longitude, member_status);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202609-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (bike_type, start_time, end_time, start_station, end_station, start_latitude, start_longitude, end_latitude, end_longitude, member_status);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_202610-bluebikes-tripdata.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (bike_type, start_time, end_time, start_station, end_station, start_latitude, start_longitude, end_latitude, end_longitude, member_status);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_hubway_Trips_2011.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, end_station, bike_id, member_status, zip_code, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_hubway_Trips_2012.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, end_station, bike_id, member_status, zip_code, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_hubway_Trips_2013.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, end_station, bike_id, member_status, zip_code, gender);
LOAD DATA LOCAL INFILE '/Users/audendavis/Documents/Github/School/Untitled/data_processed/processed_hubway_Trips_2014.csv' INTO TABLE ride_load_stage CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"' LINES TERMINATED BY '\r\n' IGNORE 1 LINES (start_time, end_time, start_station, end_station, bike_id, member_status, zip_code, gender);

DELIMITER $$

CREATE PROCEDURE load_processed_data()
BEGIN
  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    ROLLBACK;
    RESIGNAL;
  END;

  START TRANSACTION;

CREATE TEMPORARY TABLE load_normalized_rides AS
SELECT
  load_row_id,
  CASE
    WHEN LOCATE('/', TRIM(start_time)) > 0
      THEN STR_TO_DATE(TRIM(start_time), '%m/%d/%Y %H:%i')
    WHEN LOCATE('.', TRIM(start_time)) > 0
      THEN STR_TO_DATE(TRIM(start_time), '%Y-%m-%d %H:%i:%s.%f')
    ELSE STR_TO_DATE(TRIM(start_time), '%Y-%m-%d %H:%i:%s')
  END AS start_time,
  CASE
    WHEN LOCATE('/', TRIM(end_time)) > 0
      THEN STR_TO_DATE(TRIM(end_time), '%m/%d/%Y %H:%i')
    WHEN LOCATE('.', TRIM(end_time)) > 0
      THEN STR_TO_DATE(TRIM(end_time), '%Y-%m-%d %H:%i:%s.%f')
    ELSE STR_TO_DATE(TRIM(end_time), '%Y-%m-%d %H:%i:%s')
  END AS end_time,
  CAST(NULLIF(TRIM(birth_year), '') AS UNSIGNED) AS birth_year,
  NULLIF(TRIM(start_station), '') AS start_station,
  CAST(NULLIF(TRIM(start_latitude), '') AS DECIMAL(9, 6)) AS start_latitude,
  CAST(NULLIF(TRIM(start_longitude), '') AS DECIMAL(9, 6)) AS start_longitude,
  NULLIF(TRIM(end_station), '') AS end_station,
  CAST(NULLIF(TRIM(end_latitude), '') AS DECIMAL(9, 6)) AS end_latitude,
  CAST(NULLIF(TRIM(end_longitude), '') AS DECIMAL(9, 6)) AS end_longitude,
  NULLIF(TRIM(member_status), '') AS member_status,
  COALESCE(NULLIF(TRIM(bike_type), ''), 'unknown') AS bike_type,
  NULLIF(LOWER(TRIM(gender)), '') AS gender,
  NULLIF(TRIM(zip_code), '') AS zip_code,
  NULLIF(TRIM(bike_id), '') AS source_bike_id
FROM ride_load_stage;

UPDATE load_normalized_rides
SET
  start_station = COALESCE(
    start_station,
    CASE
      WHEN start_latitude IS NOT NULL AND start_longitude IS NOT NULL
        THEN CONCAT('Unknown station (', start_latitude, ', ', start_longitude, ')')
      ELSE 'Unknown station'
    END
  ),
  end_station = COALESCE(
    end_station,
    CASE
      WHEN end_latitude IS NOT NULL AND end_longitude IS NOT NULL
        THEN CONCAT('Unknown station (', end_latitude, ', ', end_longitude, ')')
      ELSE 'Unknown station'
    END
  );

CREATE TEMPORARY TABLE load_station_names AS
SELECT DISTINCT station_name
FROM (
  SELECT
    CASE endpoints.endpoint
      WHEN 1 THEN NULLIF(TRIM(rides.start_station), '')
      ELSE NULLIF(TRIM(rides.end_station), '')
    END AS station_name
  FROM load_normalized_rides AS rides
  CROSS JOIN (
    SELECT 1 AS endpoint
    UNION ALL
    SELECT 2
  ) AS endpoints
) AS names
WHERE station_name IS NOT NULL;

CREATE TEMPORARY TABLE load_station_dim AS
SELECT
  ROW_NUMBER() OVER (ORDER BY station_name) AS station_id,
  station_name
FROM load_station_names;

CREATE TEMPORARY TABLE load_end_station_dim AS
SELECT station_id, station_name
FROM load_station_dim;

CREATE TEMPORARY TABLE load_coordinate_dim AS
SELECT
  ROW_NUMBER() OVER (ORDER BY latitude, longitude) AS coordinate_id,
  latitude,
  longitude
FROM (
  SELECT DISTINCT latitude, longitude
  FROM (
    SELECT
      CASE endpoints.endpoint
        WHEN 1 THEN rides.start_latitude
        ELSE rides.end_latitude
      END AS latitude,
      CASE endpoints.endpoint
        WHEN 1 THEN rides.start_longitude
        ELSE rides.end_longitude
      END AS longitude
    FROM load_normalized_rides AS rides
    CROSS JOIN (
      SELECT 1 AS endpoint
      UNION ALL
      SELECT 2
    ) AS endpoints
  ) AS observed_coordinates
  WHERE latitude IS NOT NULL AND longitude IS NOT NULL
) AS coordinates;

CREATE TEMPORARY TABLE load_station_coordinates AS
SELECT
  station_name,
  latitude,
  longitude,
  MIN(observed_at) AS moved_as_of
FROM (
  SELECT
    CASE endpoints.endpoint
      WHEN 1 THEN rides.start_station
      ELSE rides.end_station
    END AS station_name,
    CASE endpoints.endpoint
      WHEN 1 THEN rides.start_latitude
      ELSE rides.end_latitude
    END AS latitude,
    CASE endpoints.endpoint
      WHEN 1 THEN rides.start_longitude
      ELSE rides.end_longitude
    END AS longitude,
    CASE endpoints.endpoint
      WHEN 1 THEN rides.start_time
      ELSE rides.end_time
    END AS observed_at
  FROM load_normalized_rides AS rides
  CROSS JOIN (
    SELECT 1 AS endpoint
    UNION ALL
    SELECT 2
  ) AS endpoints
) AS observations
WHERE station_name IS NOT NULL
  AND latitude IS NOT NULL
  AND longitude IS NOT NULL
GROUP BY station_name, latitude, longitude;

CREATE TEMPORARY TABLE load_station_coordinate_dim AS
SELECT
  ROW_NUMBER() OVER (ORDER BY station_id, coordinate_id) AS station_coordinate_id,
  station_id,
  coordinate_id,
  moved_as_of
FROM (
  SELECT
    stations.station_id,
    coordinates.coordinate_id,
    station_coordinates.moved_as_of
  FROM load_station_coordinates AS station_coordinates
  JOIN load_station_dim AS stations
    ON stations.station_name = station_coordinates.station_name
  JOIN load_coordinate_dim AS coordinates
    ON coordinates.latitude = station_coordinates.latitude
    AND coordinates.longitude = station_coordinates.longitude
) AS station_coordinate_rows;

CREATE TEMPORARY TABLE load_bike_type_dim AS
SELECT
  ROW_NUMBER() OVER (ORDER BY bike_type_name) AS bike_type_id,
  bike_type_name
FROM (
  SELECT 'unknown' AS bike_type_name
  UNION
  SELECT DISTINCT bike_type
  FROM load_normalized_rides
) AS bike_types;

CREATE TEMPORARY TABLE load_rider_type_dim AS
SELECT
  ROW_NUMBER() OVER (ORDER BY rider_type_name) AS rider_type_id,
  rider_type_name
FROM (
  SELECT 'unknown' AS rider_type_name
  UNION
  SELECT DISTINCT COALESCE(member_status, 'unknown')
  FROM load_normalized_rides
) AS rider_types;

-- Source bike IDs can be alphanumeric; generate integer surrogate IDs for the INT schema.
CREATE TEMPORARY TABLE load_bike_dim AS
SELECT
  ROW_NUMBER() OVER (ORDER BY source_bike_id) AS bike_id,
  source_bike_id
FROM (
  SELECT DISTINCT source_bike_id
  FROM load_normalized_rides
  WHERE source_bike_id IS NOT NULL
) AS source_bikes;

INSERT INTO station (station_id, station_name)
SELECT station_id, station_name
FROM load_station_dim;

INSERT INTO coordinate (coordinate_id, latitude, longitude)
SELECT coordinate_id, latitude, longitude
FROM load_coordinate_dim;

INSERT INTO stationCoordinate (
  station_coordinate_id,
  coordinate_id,
  station_id,
  moved_as_of
)
SELECT
  station_coordinate_id,
  coordinate_id,
  station_id,
  moved_as_of
FROM load_station_coordinate_dim;

INSERT INTO bikeType (bike_type_id, bike_type_name)
SELECT bike_type_id, bike_type_name
FROM load_bike_type_dim;

INSERT INTO bike (bike_id)
SELECT bike_id
FROM load_bike_dim;

INSERT INTO riderType (rider_type_id, rider_type_name)
SELECT rider_type_id, rider_type_name
FROM load_rider_type_dim;

INSERT INTO ride (
  ride_id,
  start_time,
  end_time,
  start_station_id,
  end_station_id,
  bike_id,
  bike_type_id,
  rider_type_id,
  zipcode,
  gender,
  birth_year
)
SELECT
  rides.load_row_id,
  rides.start_time,
  rides.end_time,
  start_stations.station_id,
  end_stations.station_id,
  bikes.bike_id,
  bike_types.bike_type_id,
  rider_types.rider_type_id,
  rides.zip_code,
  rides.gender,
  rides.birth_year
FROM load_normalized_rides AS rides
LEFT JOIN load_station_dim AS start_stations
  ON start_stations.station_name = rides.start_station
LEFT JOIN load_end_station_dim AS end_stations
  ON end_stations.station_name = rides.end_station
LEFT JOIN load_bike_dim AS bikes
  ON bikes.source_bike_id = rides.source_bike_id
LEFT JOIN load_bike_type_dim AS bike_types
  ON bike_types.bike_type_name = rides.bike_type
LEFT JOIN load_rider_type_dim AS rider_types
  ON rider_types.rider_type_name = COALESCE(rides.member_status, 'unknown');

COMMIT;
END$$

DELIMITER ;

CALL load_processed_data();