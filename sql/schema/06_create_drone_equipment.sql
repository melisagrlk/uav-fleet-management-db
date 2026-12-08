-- Project: UAV Fleet Management Database
-- Purpose: Store synthetic inventory categories

USE uav_fleet_db;

CREATE TABLE IF NOT EXISTS drone_equipment (
    drone_id INT UNSIGNED NOT NULL,
    equip_type VARCHAR(100) NOT NULL,

    CONSTRAINT pk_drone_equipment
        PRIMARY KEY (drone_id, equip_type),

    CONSTRAINT fk_equipment_drone
        FOREIGN KEY (drone_id)
        REFERENCES drone (drone_id)
        ON DELETE RESTRICT
        ON UPDATE RESTRICT,

    CONSTRAINT chk_equip_type
        CHECK (CHAR_LENGTH(TRIM(equip_type)) > 0)

) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_0900_ai_ci;