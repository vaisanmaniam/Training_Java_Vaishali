USE day10_bank;
DROP TRIGGER IF EXISTS trg_balance_guard; DROP TRIGGER IF EXISTS trg_txn_ins; DROP TRIGGER IF EXISTS trg_txn_upd; DROP TRIGGER IF EXISTS trg_txn_del; DROP TRIGGER IF EXISTS trg_txn_date;
DELIMITER $$
CREATE TRIGGER trg_balance_guard BEFORE UPDATE ON accounts FOR EACH ROW
BEGIN IF NEW.account_type='SAVINGS' AND NEW.balance<0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Savings balance cannot be negative'; END IF; END$$
CREATE TRIGGER trg_txn_ins AFTER INSERT ON account_transaction FOR EACH ROW
BEGIN INSERT INTO transaction_audit(transaction_id,account_id,action_type,new_amount,changed_by) VALUES(NEW.transaction_id,NEW.account_id,'INSERT',NEW.amount,CURRENT_USER()); UPDATE accounts SET last_txn_date=NEW.txn_time WHERE account_id=NEW.account_id; END$$
CREATE TRIGGER trg_txn_upd AFTER UPDATE ON account_transaction FOR EACH ROW
BEGIN INSERT INTO transaction_audit(transaction_id,account_id,action_type,old_amount,new_amount,changed_by) VALUES(NEW.transaction_id,NEW.account_id,'UPDATE',OLD.amount,NEW.amount,CURRENT_USER()); END$$
CREATE TRIGGER trg_txn_del AFTER DELETE ON account_transaction FOR EACH ROW
BEGIN INSERT INTO transaction_audit(transaction_id,account_id,action_type,old_amount,changed_by) VALUES(OLD.transaction_id,OLD.account_id,'DELETE',OLD.amount,CURRENT_USER()); END$$
CREATE TRIGGER trg_txn_date AFTER UPDATE ON account_transaction FOR EACH ROW
BEGIN UPDATE accounts SET last_txn_date=NEW.txn_time WHERE account_id=NEW.account_id; END$$
DELIMITER ;
