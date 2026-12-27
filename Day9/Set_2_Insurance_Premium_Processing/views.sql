USE day9_insurance;
CREATE OR REPLACE VIEW vw_policy_due AS SELECT p.policy_id,p.policy_number,c.customer_name,c.email,p.due_date,p.premium,p.
status FROM policy p JOIN policy_customer c ON c.customer_id=p.customer_id WHERE p.due_date BETWEEN CURDATE() AND CURDATE()+INTERVAL 30 
DAY AND p.status='ACTIVE';
SELECT * FROM vw_policy_due;
