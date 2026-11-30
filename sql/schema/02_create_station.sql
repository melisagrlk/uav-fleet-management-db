-- Purpose: create station reference table

USE uav_fleet_db;

CREATE TABLE IF NOT EXISTS station (
    station_id INT UNSIGNED AUTO_INCREMENT,
    station_name VARCHAR(100) NOT NULL,

    CONSTRAINT pk_station 
        PRIMARY KEY (station_id),

    CONSTRAINT uq_station_name
        UNIQUE (station_name),

    CONSTRAINT chk_station_name
        CHECK (CHAR_LENGTH(TRIM(station_name)) > 0)

) ENGINE = InnoDB;
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_0900_ai_ci;