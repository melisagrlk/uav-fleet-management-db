USE uav_fleet_db;

-- Test COMMIT
START TRANSACTION;

INSERT INTO system_config (param_key, param_value)
VALUES ('transaction_test', 'active');

COMMIT;

SELECT *
FROM system_config
WHERE param_key = 'transaction_test';


-- Test ROLLBACK
START TRANSACTION;

UPDATE system_config
SET param_value = 'changed'
WHERE param_key = 'transaction_test';

ROLLBACK;

SELECT *
FROM system_config
WHERE param_key = 'transaction_test';


-- Test SAVEPOINT
START TRANSACTION;

UPDATE system_config
SET param_value = 'step1'
WHERE param_key = 'transaction_test';

SAVEPOINT first_step;

UPDATE system_config
SET param_value = 'step2'
WHERE param_key = 'transaction_test';

ROLLBACK TO SAVEPOINT first_step;

SELECT *
FROM system_config
WHERE param_key = 'transaction_test';

ROLLBACK;


-- Clean up test records
START TRANSACTION;

DELETE FROM system_config
WHERE param_key = 'transaction_test';

COMMIT;

SELECT * FROM system_config;