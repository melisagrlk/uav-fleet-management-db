-- Project: UAV Fleet Management Database
-- Purpose: Store database audit events

USE uav_fleet_db;

CREATE TABLE IF NOT EXISTS audit_log (
    audit_id BIGINT UNSIGNED AUTO_INCREMENT,
    event_time DATETIME(6) NOT NULL
        DEFAULT CURRENT_TIMESTAMP(6),
    table_name VARCHAR(64) NOT NULL,
    operation_type VARCHAR(10) NOT NULL,
    description VARCHAR(255) NOT NULL,

    CONSTRAINT pk_audit_log
        PRIMARY KEY (audit_id),

    CONSTRAINT chk_audit_operation
        CHECK (operation_type IN (
            'INSERT', 'UPDATE', 'DELETE'
        )),

    CONSTRAINT chk_audit_table_name
        CHECK (CHAR_LENGTH(TRIM(table_name)) > 0),

    CONSTRAINT chk_audit_description
        CHECK (CHAR_LENGTH(TRIM(description)) > 0)

) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_0900_ai_ci;