USE day10_retail; DROP TRIGGER IF EXISTS trg_price_before; DROP TRIGGER IF EXISTS trg_price_after;
DELIMITER $$
CREATE TRIGGER trg_price_before BEFORE UPDATE ON product_price FOR EACH ROW
BEGIN IF NEW.selling_price<NEW.cost_price THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Selling price cannot be lower than cost price'; END IF; END$$
CREATE TRIGGER trg_price_after AFTER UPDATE ON product_price FOR EACH ROW
BEGIN IF NOT(OLD.selling_price <=> NEW.selling_price) THEN INSERT INTO price_audit(product_id,old_price,new_price,changed_by) VALUES(OLD.product_id,OLD.selling_price,NEW.selling_price,CURRENT_USER()); END IF; END$$
DELIMITER ;
