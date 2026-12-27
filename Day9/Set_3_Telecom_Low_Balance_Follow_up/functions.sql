USE day9_telecom; DROP FUNCTION IF EXISTS fn_validity_days_left;
DELIMITER $$
CREATE FUNCTION fn_validity_days_left(p_end DATE) RETURNS INT DETERMINISTIC
BEGIN RETURN DATEDIFF(p_end,CURDATE()); END$$
DELIMITER ;
SELECT subscriber_id,subscriber_name,validity_end,fn_validity_days_left(validity_end) validity_days_left FROM subscriber;
