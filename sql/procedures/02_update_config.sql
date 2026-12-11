USE uav_fleet_db;

DROP PROCEDURE IF EXISTS update_config;

DELIMITER $$

CREATE PROCEDURE update_config(
    IN p_key VARCHAR(100),
    IN p_value VARCHAR(255)
)
BEGIN
    UPDATE system_config
    SET param_value = p_value
    WHERE param_key = p_key;
END$$

DELIMITER ;