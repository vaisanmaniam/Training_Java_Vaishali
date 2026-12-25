USE day8_retail_reservation;

-- Successful stock reservation transaction.
START TRANSACTION;

SELECT product_id,product_name,stock_quantity
FROM products
WHERE product_id=101
FOR UPDATE;

-- Conditional decrement prevents stock from becoming negative.
UPDATE products
SET stock_quantity=stock_quantity-2
WHERE product_id=101 AND stock_quantity>=2;

SET @stock_updated=ROW_COUNT();

-- Insert order and order line only when stock was successfully reserved.
INSERT INTO orders(customer_id,order_status)
SELECT 501,'PLACED' WHERE @stock_updated=1;

SET @new_order_id=LAST_INSERT_ID();

INSERT INTO order_lines(order_id,product_id,quantity,unit_price)
SELECT @new_order_id,101,2,55000 WHERE @stock_updated=1;

-- If @stock_updated=0, ROLLBACK and do not place the order.
SELECT @stock_updated AS stock_update_count,@new_order_id AS created_order_id;
COMMIT;

-- Insufficient stock rollback demonstration.
START TRANSACTION;
UPDATE products
SET stock_quantity=stock_quantity-999
WHERE product_id=302 AND stock_quantity>=999;
SET @insufficient_stock=ROW_COUNT();

-- No order is inserted when stock update affects zero rows.
INSERT INTO orders(customer_id,order_status)
SELECT 502,'PLACED' WHERE @insufficient_stock=1;

SELECT @insufficient_stock AS stock_update_count;
ROLLBACK;

SELECT product_id,product_name,stock_quantity
FROM products ORDER BY product_id;

-- Payment failure: release previously reserved stock and cancel order atomically.
-- Replace the sample order_id below with an existing placed order if required.
START TRANSACTION;
UPDATE products p
JOIN order_lines ol ON ol.product_id=p.product_id
SET p.stock_quantity=p.stock_quantity+ol.quantity
WHERE ol.order_id=1;
UPDATE orders SET order_status='CANCELLED' WHERE order_id=1;
COMMIT;
