USE day8_bank_transfer;

-- Monthly statement with running balance, ROW_NUMBER and LAG.
-- This report uses the transaction ledger and the opening balance in accounts
-- as a demonstration. For production, store a signed amount per account.
WITH account_activity AS (
  SELECT from_account AS account_id, transaction_date,
         transaction_id, -amount AS signed_amount,
         'TRANSFER_OUT' AS activity
  FROM bank_transactions
  WHERE transaction_status='SUCCESS'
  UNION ALL
  SELECT to_account AS account_id, transaction_date,
         transaction_id, amount AS signed_amount,
         'TRANSFER_IN' AS activity
  FROM bank_transactions
  WHERE transaction_status='SUCCESS'
),
monthly_statement AS (
  SELECT account_id,transaction_date,transaction_id,activity,signed_amount,
         ROW_NUMBER() OVER(
           PARTITION BY account_id
           ORDER BY transaction_date,transaction_id
         ) AS row_num,
         SUM(signed_amount) OVER(
           PARTITION BY account_id
           ORDER BY transaction_date,transaction_id
           ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
         ) AS running_net_movement
  FROM account_activity
)
SELECT account_id,transaction_date,transaction_id,activity,signed_amount,
       row_num,
       LAG(running_net_movement) OVER(
         PARTITION BY account_id ORDER BY transaction_date,transaction_id
       ) AS previous_balance_movement,
       running_net_movement
FROM monthly_statement
ORDER BY account_id,transaction_date,transaction_id;

-- Autocommit demonstration:
-- With autocommit=1 each statement commits independently.
SELECT @@autocommit;
SET autocommit=0;
START TRANSACTION;
UPDATE accounts SET balance=balance+100 WHERE account_id=102;
ROLLBACK;
SET autocommit=1;
SELECT account_id,balance FROM accounts WHERE account_id=102;
