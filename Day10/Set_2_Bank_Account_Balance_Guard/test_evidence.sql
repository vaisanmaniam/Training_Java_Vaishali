USE day10_bank;
INSERT INTO account_transaction(account_id,txn_type,amount) VALUES(1,'DEPOSIT',500);
UPDATE account_transaction SET amount=550 WHERE transaction_id=1;
DELETE FROM account_transaction WHERE transaction_id=1;
SELECT * FROM transaction_audit; SELECT * FROM accounts;
-- Expected error: UPDATE accounts SET balance=-1 WHERE account_id=1;
-- Batch statement demonstration; expected entire failing statement rollback:
-- UPDATE accounts SET balance=CASE account_id WHEN 1 THEN balance+100 WHEN 2 THEN balance+100 WHEN 3 THEN -1 WHEN 4 THEN balance+100 ELSE balance+100 END WHERE account_id IN(1,2,3,4,5);
SELECT TRIGGER_NAME,EVENT_MANIPULATION,ACTION_TIMING FROM information_schema.TRIGGERS WHERE TRIGGER_SCHEMA='day10_bank';
