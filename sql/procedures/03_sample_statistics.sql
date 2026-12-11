USE uav_fleet_db;

DROP PROCEDURE IF EXISTS sample_statistics;

DELIMITER $$

CREATE PROCEDURE sample_statistics()
BEGIN
    SELECT
        COUNT(*) AS total_samples,
        MIN(sample_value) AS min_value,
        MAX(sample_value) AS max_value,
        ROUND(AVG(sample_value), 2) AS avg_value,
        ROUND(STDDEV_POP(sample_value), 2) AS std_dev
    FROM benchmark_samples;
END$$

DELIMITER ;