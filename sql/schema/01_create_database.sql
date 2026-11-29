-- project : UAV Fleet Management Database
-- Database Engine : MySQL 8.0
-- Purpose: Initialize the project database

CREATE DATABASE IF NOT EXISTS uav_fleet_db
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_general_ci;

USE uav_fleet_db;

SELECT DATABASE() AS active_database;