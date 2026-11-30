-- Project: UAV Fleet Management Database
-- Purpose: Relational query examples using synthetic records

USE uav_fleet_db;

-- Query 1: INNER JOIN

SELECT
    m.mission_id,
    m.mission_name,
    o.first_name,
    o.last_name
FROM mission AS m
INNER JOIN operator AS o
    ON m.operator_id = o.operator_id
ORDER BY m.mission_id;


-- Query 2: LEFT JOIN

SELECT
    o.operator_id,
    o.first_name,
    o.last_name,
    m.mission_name
FROM operator AS o
LEFT JOIN mission AS m
    ON o.operator_id = m.operator_id
ORDER BY o.operator_id, m.mission_id;


-- Query 3: RIGHT JOIN

SELECT
    o.operator_id,
    o.first_name,
    o.last_name,
    m.mission_name
FROM mission AS m
RIGHT JOIN operator AS o
    ON m.operator_id = o.operator_id
ORDER BY o.operator_id, m.mission_id;


-- Query 4: Aggregate query

SELECT
    o.operator_id,
    o.first_name,
    o.last_name,
    COUNT(m.mission_id) AS total_missions
FROM operator AS o
LEFT JOIN mission AS m
    ON o.operator_id = m.operator_id
GROUP BY
    o.operator_id,
    o.first_name,
    o.last_name
ORDER BY o.operator_id;