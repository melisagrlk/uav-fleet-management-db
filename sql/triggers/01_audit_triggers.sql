USE uav_fleet_db;

DROP TRIGGER IF EXISTS trg_station_insert;
DROP TRIGGER IF EXISTS trg_config_update;
DROP TRIGGER IF EXISTS trg_station_delete;

DELIMITER $$

-- Log new station records
CREATE TRIGGER trg_station_insert
AFTER INSERT ON station
FOR EACH ROW
BEGIN
    INSERT INTO audit_log (
        table_name,
        operation_type,
        description
    )
    VALUES (
        'station',
        'INSERT',
        CONCAT('Station added: ', NEW.station_name)
    );
END$$

-- Log configuration changes
CREATE TRIGGER trg_config_update
AFTER UPDATE ON system_config
FOR EACH ROW
BEGIN
    INSERT INTO audit_log (
        table_name,
        operation_type,
        description
    )
    VALUES (
        'system_config',
        'UPDATE',
        LEFT(CONCAT(
            NEW.param_key, ': ',
            OLD.param_value, ' -> ', NEW.param_value
        ), 255)
    );
END$$

-- Log deleted station records
CREATE TRIGGER trg_station_delete
AFTER DELETE ON station
FOR EACH ROW
BEGIN
    INSERT INTO audit_log (
        table_name,
        operation_type,
        description
    )
    VALUES (
        'station',
        'DELETE',
        CONCAT('Station deleted: ', OLD.station_name)
    );
END$$

DELIMITER ;