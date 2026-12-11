USE uav_fleet_db;

DROP PROCEDURE IF EXISTS add_station;

DELIMITER $$

CREATE PROCEDURE add_station(
    IN p_station_name VARCHAR(100)
)
BEGIN
    INSERT INTO station (station_name)
    VALUES (p_station_name);
END$$

DELIMITER ;