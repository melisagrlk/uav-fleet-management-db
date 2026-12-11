USE uav_fleet_db;

START TRANSACTION;

UPDATE system_config
SET param_value = REPEAT('A', 255)
WHERE param_key = 'schema_version';

SELECT
    param_key,
    CHAR_LENGTH(param_value) AS value_length
FROM system_config
WHERE param_key = 'schema_version';

SELECT
    audit_id,
    operation_type,
    CHAR_LENGTH(description) AS description_length
FROM audit_log;

ROLLBACK;

SELECT * FROM system_config;

SELECT COUNT(*) AS total_audit_records
FROM audit_log;