USE day9_retail;
CREATE OR REPLACE VIEW vw_order_summary AS SELECT o.order_id,c.customer_name,o.order_date,o.status,SUM(ol.quantity*ol.unit_price) order_total FROM customer_order o JOIN customer c ON c.customer_id=o.customer_id LEFT JOIN order_line ol ON ol.order_id=o.order_id GROUP BY o.order_id,c.customer_name,o.order_date,o.status;
CREATE OR REPLACE VIEW vw_low_stock AS SELECT p.product_id,p.product_name,s.quantity,s.reorder_level FROM product p JOIN stock s ON s.product_id=p.product_id WHERE s.quantity<=s.reorder_level;
CREATE OR REPLACE VIEW vw_stock_edit AS SELECT product_id,quantity,reorder_level FROM stock WHERE quantity>=0 WITH CHECK OPTION;
SELECT * FROM vw_order_summary; SELECT * FROM vw_low_stock;
UPDATE vw_stock_edit SET quantity=6 WHERE product_id=2;
SELECT * FROM vw_stock_edit;

