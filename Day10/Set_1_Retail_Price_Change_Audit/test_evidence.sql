USE day10_retail;
UPDATE product_price SET selling_price=675 WHERE product_id=1;
SELECT * FROM price_audit;
UPDATE product_price SET selling_price=selling_price+10 WHERE product_id IN(2,3,4);
SELECT * FROM price_audit;
-- Expected SIGNAL error; execute separately: UPDATE product_price SET selling_price=100 WHERE product_id=1;
SELECT TRIGGER_NAME,EVENT_MANIPULATION,ACTION_TIMING FROM information_schema.TRIGGERS WHERE TRIGGER_SCHEMA='day10_retail';
