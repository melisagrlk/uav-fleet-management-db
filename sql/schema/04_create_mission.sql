USE uav_fleet_db;

CREATE TABLE IF NOT EXISTS mission (
    mission_id INT UNSIGNED AUTO_INCREMENT,
    mission_name VARCHAR(100) NOT NULL,
    operator_id INT UNSIGNED NOT NULL,

    CONSTRAINT pk_mission
        PRIMARY KEY (mission_id),

    CONSTRAINT chk_mission_name
        CHECK (CHAR_LENGTH(TRIM(mission_name)) > 0),

    CONSTRAINT fk_mission_operator
        FOREIGN KEY (operator_id)
        REFERENCES operator (operator_id)
        ON DELETE RESTRICT
        ON UPDATE RESTRICT

) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_0900_ai_ci;