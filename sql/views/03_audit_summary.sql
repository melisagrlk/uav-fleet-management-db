USE uav_fleet_db;

CREATE OR REPLACE VIEW v_audit_summary AS
SELECT
    table_name,
    operation_type,
    COUNT(*) AS total_operations
FROM audit_log
GROUP BY table_name, operation_type;