USE bank_loan_portfolio;

-- 1 overdue proxy: no repayment in last 90 days (instalment schedule not supplied)
SELECT l.loan_id,c.customer_name,MAX(r.repayment_date) last_repayment FROM loans l JOIN customers c ON c.customer_id=l.customer_id LEFT JOIN repayments r ON r.loan_id=l.loan_id WHERE l.loan_status='ACTIVE' GROUP BY l.loan_id,c.customer_name HAVING MAX(r.repayment_date) IS NULL OR MAX(r.repayment_date)<DATE_SUB(CURRENT_DATE,INTERVAL 90 DAY);
-- 2 customers with loans in multiple branches
SELECT c.customer_name,COUNT(DISTINCT l.branch_id) branch_count FROM customers c JOIN loans l ON l.customer_id=c.customer_id GROUP BY c.customer_id,c.customer_name HAVING COUNT(DISTINCT l.branch_id)>1;
-- 3 guarantors who are also borrowers
SELECT DISTINCT g.guarantor_customer_id,c.customer_name FROM guarantors g JOIN customers c ON c.customer_id=g.guarantor_customer_id JOIN loans l ON l.customer_id=g.guarantor_customer_id;
-- 4 branches with no loans
SELECT b.branch_name FROM branches b LEFT JOIN loans l ON l.branch_id=b.branch_id WHERE l.loan_id IS NULL;
-- 5 customer exposure above average branch total (correlated scalar benchmark)
SELECT c.customer_name,SUM(l.loan_amount) total_exposure FROM customers c JOIN loans l ON l.customer_id=c.customer_id GROUP BY c.customer_id,c.customer_name HAVING SUM(l.loan_amount)>(SELECT AVG(branch_total) FROM(SELECT SUM(loan_amount) branch_total FROM loans GROUP BY branch_id) x);
-- 6 has a loan but no repayment in last 60 days
SELECT c.customer_name FROM customers c WHERE EXISTS(SELECT 1 FROM loans l WHERE l.customer_id=c.customer_id) AND NOT EXISTS(SELECT 1 FROM loans l JOIN repayments r ON r.loan_id=l.loan_id WHERE l.customer_id=c.customer_id AND r.repayment_date>=DATE_SUB(CURRENT_DATE,INTERVAL 60 DAY));
-- 7 loan repayment detail (INNER JOIN)
SELECT l.loan_id,c.customer_name,r.repayment_date,r.amount FROM loans l JOIN customers c ON c.customer_id=l.customer_id JOIN repayments r ON r.loan_id=l.loan_id;
-- 8 loans without repayments
SELECT l.loan_id,c.customer_name FROM loans l JOIN customers c ON c.customer_id=l.customer_id LEFT JOIN repayments r ON r.loan_id=l.loan_id WHERE r.repayment_id IS NULL;
-- 9 branch max greater than average of branch maximums
SELECT b.branch_name,MAX(l.loan_amount) highest_loan FROM branches b JOIN loans l ON l.branch_id=b.branch_id GROUP BY b.branch_id,b.branch_name HAVING MAX(l.loan_amount)>(SELECT AVG(mx) FROM(SELECT MAX(loan_amount) mx FROM loans GROUP BY branch_id) x);
-- 10 loans above their own branch average (uncorrelated derived table)
SELECT c.customer_name,b.branch_name,l.loan_amount FROM loans l JOIN customers c ON c.customer_id=l.customer_id JOIN branches b ON b.branch_id=l.branch_id JOIN(SELECT branch_id,AVG(loan_amount) avg_amt FROM loans GROUP BY branch_id) x ON x.branch_id=l.branch_id WHERE l.loan_amount>x.avg_amt;
