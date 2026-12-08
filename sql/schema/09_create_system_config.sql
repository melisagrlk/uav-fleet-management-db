-- Project: UAV Fleet Management Database
-- Purpose: Store offline database simulation metadata

USE uav_fleet_db;

CREATE TABLE IF NOT EXISTS system_config (
    param_key VARCHAR(100) NOT NULL,
    param_value VARCHAR(255) NOT NULL,

    CONSTRAINT pk_system_config
        PRIMARY KEY (param_key),

    CONSTRAINT chk_param_key
        CHECK (CHAR_LENGTH(TRIM(param_key)) > 0),

    CONSTRAINT chk_param_value
        CHECK (CHAR_LENGTH(TRIM(param_value)) > 0)

) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_0900_ai_ci;