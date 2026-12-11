USE uav_fleet_db;

CREATE OR REPLACE VIEW v_hourly_statistics AS
SELECT
    DATE(sample_time) AS sample_date,
    HOUR(sample_time) AS sample_hour,
    COUNT(*) AS total_samples,
    MIN(sample_value) AS min_value,
    MAX(sample_value) AS max_value,
    ROUND(AVG(sample_value), 2) AS avg_value
FROM benchmark_samples
GROUP BY DATE(sample_time), HOUR(sample_time);