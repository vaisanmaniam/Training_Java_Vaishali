USE day9_insurance; DROP PROCEDURE IF EXISTS sp_renew_policy;
DELIMITER $$
CREATE PROCEDURE sp_renew_policy(IN p_policy_id INT,IN p_new_due_date DATE)
BEGIN
DECLARE v_status VARCHAR(20); DECLARE v_pending INT DEFAULT 0; DECLARE v_old DECIMAL(10,2);
DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
START TRANSACTION;
SELECT status,premium INTO v_status,v_old FROM policy WHERE policy_id=p_policy_id FOR UPDATE;
IF v_status IS NULL OR v_status<>'ACTIVE' THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Only active policies can be renewed'; END IF;
SELECT COUNT(*) INTO v_pending FROM claim WHERE policy_id=p_policy_id AND claim_status='PENDING';
IF v_pending>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Policy has a pending claim'; END IF;
UPDATE policy SET due_date=p_new_due_date WHERE policy_id=p_policy_id;
INSERT INTO policy_audit(policy_id,action_name,old_premium,new_premium) VALUES(p_policy_id,'RENEW',v_old,v_old);
COMMIT; END$$
DELIMITER ;
CALL sp_renew_policy(1,CURDATE()+INTERVAL 1 YEAR); SELECT * FROM policy_audit;
-- Expected error: CALL sp_renew_policy(2,CURDATE()+INTERVAL 1 YEAR);
