USE uav_fleet_db;

-- Check storage engines
SELECT
    TABLE_NAME,
    ENGINE
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = 'uav_fleet_db'
AND TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;


-- Check transaction settings
SELECT
    @@transaction_isolation AS isolation_level,
    @@autocommit AS autocommit_status,
    @@innodb_flush_log_at_trx_commit AS flush_setting;


-- Test atomicity
START TRANSACTION;

CALL add_station('Transaction Test Station');

CALL update_config('schema_version', '2.0');

SELECT * FROM station;

SELECT * FROM system_config;

SELECT * FROM audit_log;

ROLLBACK;


-- Verify original records
SELECT COUNT(*) AS total_stations
FROM station;

SELECT * FROM system_config;

SELECT COUNT(*) AS total_samples
FROM benchmark_samples;

SELECT COUNT(*) AS total_audit_records
FROM audit_log;