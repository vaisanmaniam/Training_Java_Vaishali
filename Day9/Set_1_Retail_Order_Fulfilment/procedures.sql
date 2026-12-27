USE day9_retail; DROP PROCEDURE IF EXISTS sp_place_order;
DELIMITER $$
CREATE PROCEDURE sp_place_order(IN p_customer_id INT,IN p_product_id INT,IN p_quantity INT,OUT p_order_number INT)
BEGIN
DECLARE v_available INT; DECLARE v_price DECIMAL(10,2);
DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
SET p_order_number=NULL; START TRANSACTION;
IF p_quantity<=0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Quantity must be positive'; END IF;
SELECT quantity INTO v_available FROM stock WHERE product_id=p_product_id FOR UPDATE;
IF v_available IS NULL OR v_available<p_quantity THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Insufficient stock'; END IF;
SELECT selling_price INTO v_price FROM product WHERE product_id=p_product_id;
INSERT INTO customer_order(customer_id,order_date,status) VALUES(p_customer_id,NOW(),'PLACED');
SET p_order_number=LAST_INSERT_ID();
INSERT INTO order_line(order_id,product_id,quantity,unit_price) VALUES(p_order_number,p_product_id,p_quantity,v_price);
UPDATE stock SET quantity=quantity-p_quantity WHERE product_id=p_product_id;
COMMIT;
END$$
DELIMITER ;
CALL sp_place_order(1,1,2,@order_no); SELECT @order_no; SELECT * FROM stock WHERE product_id=1;
-- Expected business error: CALL sp_place_order(1,2,999,@failed_no);
