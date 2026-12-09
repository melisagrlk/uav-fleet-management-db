-- Project: UAV Fleet Management Database
-- Purpose: Validate synthetic inventory classification

USE uav_fleet_db;

-- Check disjoint specialization violations
SELECT d.drone_id
FROM drone AS d
INNER JOIN rotary_wing AS r
    ON d.drone_id = r.drone_id
INNER JOIN fixed_wing AS f
    ON d.drone_id = f.drone_id;

-- Check total specialization violations
SELECT d.drone_id
FROM drone AS d
LEFT JOIN rotary_wing AS r
    ON d.drone_id = r.drone_id
LEFT JOIN fixed_wing AS f
    ON d.drone_id = f.drone_id
WHERE r.drone_id IS NULL
  AND f.drone_id IS NULL;