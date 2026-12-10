-- Project: UAV Fleet Management Database
-- Purpose: Generate synthetic database benchmark records

USE uav_fleet_db;

CREATE TABLE IF NOT EXISTS benchmark_samples (
    sample_id BIGINT UNSIGNED AUTO_INCREMENT,
    sample_time DATETIME(6) NOT NULL,
    sample_value DECIMAL(10,2) NOT NULL,
    CONSTRAINT pk_benchmark_samples
        PRIMARY KEY (sample_id)
) ENGINE = InnoDB;

DROP PROCEDURE IF EXISTS generate_benchmark_samples;

DELIMITER $$

CREATE PROCEDURE generate_benchmark_samples(
    IN p_count INT
)
BEGIN
    DECLARE i INT DEFAULT 0;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    WHILE i < p_count DO

        INSERT INTO benchmark_samples (
            sample_time,
            sample_value
        )
        VALUES (
            TIMESTAMPADD(
                SECOND,
                i,
                '2026-01-01 00:00:00'
            ),
            ROUND(RAND() * 100, 2)
        );

        SET i = i + 1;

    END WHILE;

    COMMIT;
END$$

DELIMITER ;

CALL generate_benchmark_samples(50000);

-- Validation
SELECT COUNT(*) AS total_samples
FROM benchmark_samples;

SELECT
    MIN(sample_value) AS minimum_value,
    MAX(sample_value) AS maximum_value,
    ROUND(AVG(sample_value), 2) AS average_value
FROM benchmark_samples;

SELECT *
FROM benchmark_samples
ORDER BY sample_id
LIMIT 10;