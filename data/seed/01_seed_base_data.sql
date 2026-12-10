-- Project: UAV Fleet Management Database
-- Purpose: Generate offline synthetic seed data

USE uav_fleet_db;

START TRANSACTION;

-- 1. Synthetic station records
INSERT INTO station (station_name)
VALUES
    ('Test Station A'),
    ('Test Station B'),
    ('Test Station C');

-- 2. Synthetic operator records
INSERT INTO operator (first_name, last_name)
VALUES
    ('Test', 'Operator A'),
    ('Test', 'Operator B'),
    ('Test', 'Operator C'),
    ('Test', 'Operator D'),
    ('Test', 'Operator E');

-- 3. Simulation metadata
INSERT INTO system_config (param_key, param_value)
VALUES
    ('schema_version', '1.0'),
    ('dataset_type', 'synthetic'),
    ('project_mode', 'offline');

COMMIT;

-- Validation
SELECT * FROM station;
SELECT * FROM operator;
SELECT * FROM system_config;