USE day9_telecom; DROP PROCEDURE IF EXISTS sp_recharge;
DELIMITER $$
CREATE PROCEDURE sp_recharge(IN p_subscriber_id INT,IN p_amount DECIMAL(10,2),IN p_plan VARCHAR(30),OUT p_new_balance DECIMAL(10,2))
BEGIN
DECLARE v_type VARCHAR(20); DECLARE v_balance DECIMAL(10,2);
DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
SET p_new_balance=NULL; START TRANSACTION;
SELECT subscriber_type,balance INTO v_type,v_balance FROM subscriber WHERE subscriber_id=p_subscriber_id FOR UPDATE;
IF v_type IS NULL OR v_type<>'PREPAID' THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Recharge only allowed for prepaid subscribers'; END IF;
IF p_amount IS NULL OR p_amount<=0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Recharge amount must be positive'; END IF;
IF p_plan NOT IN('BASIC','PLUS','PREMIUM') THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Invalid recharge plan'; END IF;
UPDATE subscriber SET balance=balance+p_amount,plan_code=p_plan WHERE subscriber_id=p_subscriber_id;
SET p_new_balance=v_balance+p_amount;
INSERT INTO recharge_history(subscriber_id,amount,plan_code,balance_after) VALUES(p_subscriber_id,p_amount,p_plan,p_new_balance);
COMMIT; END$$
DELIMITER ;
CALL sp_recharge(1,100,'PLUS',@new_balance); SELECT @new_balance; SELECT * FROM recharge_history;
-- Expected errors: CALL sp_recharge(1,-10,'BASIC',@bad); CALL sp_recharge(3,100,'PLUS',@postpaid);
