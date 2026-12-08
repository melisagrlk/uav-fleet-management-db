-- Project: UAV Fleet Management Database
-- Purpose: Define synthetic inventory subtypes

USE uav_fleet_db;

CREATE TABLE IF NOT EXISTS rotary_wing (
    drone_id INT UNSIGNED NOT NULL,

    CONSTRAINT pk_rotary_wing
        PRIMARY KEY (drone_id),

    CONSTRAINT fk_rotary_wing_drone
        FOREIGN KEY (drone_id)
        REFERENCES drone (drone_id)
        ON DELETE RESTRICT
        ON UPDATE RESTRICT

) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_0900_ai_ci;


CREATE TABLE IF NOT EXISTS fixed_wing (
    drone_id INT UNSIGNED NOT NULL,

    CONSTRAINT pk_fixed_wing
        PRIMARY KEY (drone_id),

    CONSTRAINT fk_fixed_wing_drone
        FOREIGN KEY (drone_id)
        REFERENCES drone (drone_id)
        ON DELETE RESTRICT
        ON UPDATE RESTRICT

) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_0900_ai_ci;