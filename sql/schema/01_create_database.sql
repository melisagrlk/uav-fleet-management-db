-- Create the project database

CREATE DATABASE IF NOT EXISTS uav_fleet_db
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_0900_ai_ci;

USE uav_fleet_db;

SELECT DATABASE() AS active_database;