USE day9_retail; DROP PROCEDURE IF EXISTS sp_follow_up_old_pending_orders;
DELIMITER $$
CREATE PROCEDURE sp_follow_up_old_pending_orders()
BEGIN
DECLARE v_done INT DEFAULT 0; DECLARE v_id INT;
DECLARE cur CURSOR FOR SELECT order_id FROM customer_order WHERE status='PENDING' AND order_date<NOW()-INTERVAL 3 DAY;
DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_done=1;
OPEN cur; read_loop: LOOP FETCH cur INTO v_id; IF v_done=1 THEN LEAVE read_loop; END IF;
INSERT INTO follow_up(order_id,note) VALUES(v_id,'Pending more than three days; contact customer.');
END LOOP; CLOSE cur; END$$
DELIMITER ;
CALL sp_follow_up_old_pending_orders(); SELECT * FROM follow_up;
-- Set-based equivalent: INSERT INTO follow_up(order_id,note) SELECT order_id,'Pending more than three days; contact customer.' FROM customer_order WHERE status='PENDING' AND order_date<NOW()-INTERVAL 3 DAY;
DROP PROCEDURE IF EXISTS sp_validate_order_quantity;
DELIMITER $$
CREATE PROCEDURE sp_validate_order_quantity(IN p_quantity INT)
BEGIN IF p_quantity<=0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Order quantity must be positive'; END IF; SELECT 'Quantity accepted' result; END$$
DELIMITER ;
CALL sp_validate_order_quantity(2);
-- Expected error: CALL sp_validate_order_quantity(0);
