USE day9_retail; DROP FUNCTION IF EXISTS fn_order_total_with_tax;
DELIMITER $$
CREATE FUNCTION fn_order_total_with_tax(p_order_id INT,p_tax_rate DECIMAL(5,2)) RETURNS DECIMAL(12,2) READS SQL DATA
BEGIN DECLARE v_total DECIMAL(12,2) DEFAULT 0;
SELECT COALESCE(SUM(quantity*unit_price),0) INTO v_total FROM order_line WHERE order_id=p_order_id;
RETURN ROUND(v_total*(1+p_tax_rate/100),2); END$$
DELIMITER ;
SELECT order_id,fn_order_total_with_tax(order_id,18) total_with_tax FROM customer_order;
