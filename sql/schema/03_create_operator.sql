USE uav_fleet_db;

CREATE TABLE IF NOT EXISTS operator (
    operator_id INT UNSIGNED AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,

    CONSTRAINT pk_operator
        PRIMARY KEY (operator_id),

    CONSTRAINT chk_operator_first_name
        CHECK (CHAR_LENGTH(TRIM(first_name)) > 0),

    CONSTRAINT chk_operator_last_name
        CHECK (CHAR_LENGTH(TRIM(last_name)) > 0)

) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_0900_ai_ci;