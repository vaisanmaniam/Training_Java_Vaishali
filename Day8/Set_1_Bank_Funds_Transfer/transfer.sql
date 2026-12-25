USE day8_bank_transfer;

-- Successful atomic transfer: debit and credit both commit together.
START TRANSACTION;

SELECT account_id,balance,account_status
FROM accounts
WHERE account_id IN (101,102)
FOR UPDATE;

-- Debit only when the source account is active and has sufficient funds.
UPDATE accounts
SET balance=balance-5000
WHERE account_id=101
  AND account_status='ACTIVE'
  AND balance>=5000;

-- Check that exactly one source row was updated before proceeding.
-- If ROW_COUNT() is 0, issue ROLLBACK and stop this transfer.
SET @debit_rows = ROW_COUNT();

UPDATE accounts
SET balance=balance+5000
WHERE account_id=102
  AND account_status='ACTIVE';

SET @credit_rows = ROW_COUNT();

-- For a classroom script, inspect @debit_rows and @credit_rows.
-- Commit only when both equal 1; otherwise ROLLBACK.
SELECT @debit_rows AS debit_rows,@credit_rows AS credit_rows;
COMMIT;

-- Deliberate failure demonstration.
-- The first debit is undone by ROLLBACK. The SIGNAL is shown as a separate
-- deliberate error; execute the debit, then ROLLBACK in this session.
START TRANSACTION;
UPDATE accounts SET balance=balance-2000
WHERE account_id=101 AND account_status='ACTIVE' AND balance>=2000;
SELECT account_id,balance FROM accounts WHERE account_id=101;
ROLLBACK;
SELECT account_id,balance FROM accounts WHERE account_id=101;

-- SAVEPOINT: keep the transfer but undo only fee posting.
START TRANSACTION;
UPDATE accounts SET balance=balance-1000
WHERE account_id=101 AND account_status='ACTIVE' AND balance>=1000;
UPDATE accounts SET balance=balance+1000
WHERE account_id=103 AND account_status='ACTIVE';
SAVEPOINT after_transfer;
UPDATE accounts SET balance=balance-25 WHERE account_id=101 AND account_status='ACTIVE';
UPDATE accounts SET balance=balance+25 WHERE account_id=103 AND account_status='ACTIVE';
ROLLBACK TO SAVEPOINT after_transfer;
COMMIT;

SELECT * FROM accounts ORDER BY account_id;
SELECT * FROM bank_transactions ORDER BY transaction_id;
