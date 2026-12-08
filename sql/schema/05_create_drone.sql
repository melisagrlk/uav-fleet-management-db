-- Project: UAV Fleet Management Database
-- Purpose: Store synthetic device inventory records

USE uav_fleet_db;

CREATE TABLE IF NOT EXISTS drone (
    drone_id INT UNSIGNED AUTO_INCREMENT,
    serial_no VARCHAR(50) NOT NULL,
    model VARCHAR(100) NOT NULL,

    CONSTRAINT pk_drone
        PRIMARY KEY (drone_id),

    CONSTRAINT uq_drone_serial_no
        UNIQUE (serial_no),

    CONSTRAINT chk_drone_serial_no
        CHECK (CHAR_LENGTH(TRIM(serial_no)) > 0),

    CONSTRAINT chk_drone_model
        CHECK (CHAR_LENGTH(TRIM(model)) > 0)

) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_0900_ai_ci;