
DROP DATABASE IF EXISTS blue_bike;
CREATE DATABASE  IF NOT EXISTS blue_bike;
USE blue_bike;

-- Coordinate
DROP TABLE IF EXISTS coordinate;
CREATE TABLE coordinate (
  coordinate_id INT PRIMARY KEY,
  latitude DECIMAL(9,6) NOT NULL,
  longitude DECIMAL(9,6) NOT NULL,
  CONSTRAINT unq_lat_long UNIQUE(latitude, longitude)
) ;

-- Station
DROP TABLE IF EXISTS station;
CREATE TABLE station (
  station_id INT PRIMARY KEY,
  station_name VARCHAR(150) NOT NULL
) ;

-- StationCoordinate
DROP TABLE IF EXISTS stationCoordinate;
CREATE TABLE stationCoordinate (
  station_coordinate_id INT PRIMARY KEY,
  coordinate_id INT NOT NULL,
  station_id INT NOT NULL,
  moved_as_of DATETIME DEFAULT NULL,
  CONSTRAINT fk_coordinate FOREIGN KEY (coordinate_id) REFERENCES coordinate (coordinate_id),
  CONSTRAINT fk_station FOREIGN KEY (station_id) REFERENCES station (station_id)
) ;

-- BikeType
DROP TABLE IF EXISTS bikeType;
CREATE TABLE bikeType (
  bike_type_id INT PRIMARY KEY,
  bike_type_name VARCHAR(45) NOT NULL,
  CONSTRAINT unq_bike_type_name UNIQUE (bike_type_name)
) ;

-- Bike
DROP TABLE IF EXISTS bike;
CREATE TABLE bike (
  bike_id INT PRIMARY KEY
) ;

-- RiderType
DROP TABLE IF EXISTS riderType;
CREATE TABLE riderType (
  rider_type_id INT PRIMARY KEY,
  rider_type_name VARCHAR(45) NOT NULL,
  CONSTRAINT unq_rider_type_name UNIQUE (rider_type_name)
) ;

-- Ride
DROP TABLE IF EXISTS ride;
CREATE TABLE ride (
  ride_id INT PRIMARY KEY,
  start_time DATETIME NOT NULL,
  end_time DATETIME NOT NULL,
  start_station_id INT NOT NULL,
  end_station_id INT NOT NULL,
  bike_id INT,
  bike_type_id INT NOT NULL,
  rider_type_id INT NOT NULL,
  zipcode VARCHAR(32),
  gender ENUM("male", "female"),
  birth_year SMALLINT UNSIGNED DEFAULT NULL,
  CONSTRAINT fk_start_station FOREIGN KEY (start_station_id) REFERENCES station (station_id),
  CONSTRAINT fk_end_station FOREIGN KEY (end_station_id) REFERENCES station (station_id),
  CONSTRAINT fk_bike_ride FOREIGN KEY (bike_id) REFERENCES bike (bike_id),
  CONSTRAINT fk_rider_type FOREIGN KEY (rider_type_id) REFERENCES riderType (rider_type_id),
  CONSTRAINT fk_bike_type_id FOREIGN KEY (bike_type_id) REFERENCES bikeType (bike_type_id)
) ;