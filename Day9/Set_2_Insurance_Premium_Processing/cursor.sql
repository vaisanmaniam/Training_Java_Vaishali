USE day9_insurance; DROP PROCEDURE IF EXISTS sp_mark_lapsed_policies;
DELIMITER $$
CREATE PROCEDURE sp_mark_lapsed_policies(INOUT p_processed INT)
BEGIN
DECLARE v_done INT DEFAULT 0; DECLARE v_id INT; DECLARE v_premium DECIMAL(10,2);
DECLARE cur CURSOR FOR SELECT policy_id,premium FROM policy WHERE due_date<CURDATE() AND status='ACTIVE';
DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_done=1;
DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
SET p_processed=0; START TRANSACTION; OPEN cur;
policy_loop: LOOP FETCH cur INTO v_id,v_premium; IF v_done=1 THEN LEAVE policy_loop; END IF;
UPDATE policy SET status='LAPSED' WHERE policy_id=v_id;
INSERT INTO policy_audit(policy_id,action_name,old_premium,new_premium) VALUES(v_id,'MARK_LAPSED',v_premium,v_premium);
SET p_processed=p_processed+1; END LOOP;
CLOSE cur; COMMIT; END$$
DELIMITER ;
SET @processed=0; CALL sp_mark_lapsed_policies(@processed); SELECT @processed policies_processed; SELECT * FROM policy WHERE status='LAPSED';
-- Set-based alternative: UPDATE policy SET status='LAPSED' WHERE due_date<CURDATE() AND status='ACTIVE';
