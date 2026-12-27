USE day9_telecom; DROP PROCEDURE IF EXISTS sp_notify_low_balance_cursor;
DELIMITER $$
CREATE PROCEDURE sp_notify_low_balance_cursor()
BEGIN
DECLARE v_done INT DEFAULT 0; DECLARE v_id INT;
DECLARE cur CURSOR FOR SELECT subscriber_id FROM subscriber WHERE subscriber_type='PREPAID' AND balance<50;
DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_done=1;
OPEN cur; notify_loop: LOOP FETCH cur INTO v_id; IF v_done=1 THEN LEAVE notify_loop; END IF;
INSERT INTO notification(subscriber_id,message) VALUES(v_id,'Prepaid balance is below 50 units; please recharge.');
END LOOP; CLOSE cur; END$$
DELIMITER ;
CALL sp_notify_low_balance_cursor(); SELECT * FROM notification;
-- Set-based equivalent: INSERT INTO notification(subscriber_id,message) SELECT subscriber_id,'Prepaid balance is below 50 units; please recharge.' FROM subscriber WHERE subscriber_type='PREPAID' AND balance<50;
DROP PROCEDURE IF EXISTS sp_demo_recharge_error;
DELIMITER $$
CREATE PROCEDURE sp_demo_recharge_error(IN p_amount DECIMAL(10,2))
BEGIN
DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN SELECT 'Recharge rejected by business rule' error_message; RESIGNAL; END;
IF p_amount<=0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Recharge amount must be positive'; END IF;
SELECT 'Recharge amount accepted' result; END$$
DELIMITER ;
CALL sp_demo_recharge_error(10);
-- Expected error: CALL sp_demo_recharge_error(0);
