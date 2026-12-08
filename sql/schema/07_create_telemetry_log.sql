-- Project: UAV Fleet Management Database
-- Purpose: Store offline synthetic measurement records

USE uav_fleet_db;

CREATE TABLE IF NOT EXISTS telemetry_log (
    drone_id INT UNSIGNED NOT NULL,
    log_time DATETIME(6) NOT NULL,
    sample_value DECIMAL(10, 2) NOT NULL,

    CONSTRAINT pk_telemetry_log
        PRIMARY KEY (drone_id, log_time),

    CONSTRAINT fk_telemetry_drone
        FOREIGN KEY (drone_id)
        REFERENCES drone (drone_id)
        ON DELETE RESTRICT
        ON UPDATE RESTRICT

) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_0900_ai_ci;