USE uav_fleet_db;

START TRANSACTION;

-- Test INSERT trigger
CALL add_station('Test Station E');

-- Test UPDATE trigger
CALL update_config('schema_version', '1.2');

-- Test DELETE trigger
DELETE FROM station
WHERE station_name = 'Test Station E';

-- Check audit records
SELECT *
FROM audit_log
ORDER BY audit_id;

-- Undo test changes
ROLLBACK;

-- Check original data
SELECT COUNT(*) AS total_stations
FROM station;

SELECT *
FROM system_config;

SELECT COUNT(*) AS total_audit_records
FROM audit_log;