USE uav_fleet_db;

-- Index for time range queries
CREATE INDEX idx_sample_time
ON benchmark_samples (sample_time);

-- Index for value range queries
CREATE INDEX idx_sample_value
ON benchmark_samples (sample_value);

SHOW INDEX FROM benchmark_samples;