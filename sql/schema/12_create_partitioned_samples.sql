USE uav_fleet_db;

CREATE TABLE IF NOT EXISTS partitioned_samples (
    sample_id BIGINT UNSIGNED NOT NULL,
    sample_time DATETIME(6) NOT NULL,
    sample_value DECIMAL(10, 2) NOT NULL,

    PRIMARY KEY (sample_id, sample_time)
)
ENGINE = InnoDB
PARTITION BY RANGE (HOUR(sample_time)) (
    PARTITION p00_05 VALUES LESS THAN (6),
    PARTITION p06_11 VALUES LESS THAN (12),
    PARTITION p12_17 VALUES LESS THAN (18),
    PARTITION p18_23 VALUES LESS THAN MAXVALUE
);

-- Copy synthetic records
INSERT INTO partitioned_samples
SELECT sample_id, sample_time, sample_value
FROM benchmark_samples;