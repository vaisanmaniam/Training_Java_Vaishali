USE telecom_usage_billing;

-- 1. Total call minutes per plan
SELECT p.plan_name, ROUND(SUM(cr.call_minutes), 2) AS total_call_minutes
FROM plans p
JOIN subscribers s ON s.plan_id = p.plan_id
JOIN call_records cr ON cr.subscriber_id = s.subscriber_id
GROUP BY p.plan_id, p.plan_name
ORDER BY total_call_minutes DESC;

-- 2. Subscribers exceeding their data limit
-- Compare total recorded data usage per subscriber with their plan limit.
SELECT s.subscriber_name, p.plan_name, p.data_limit_gb,
       ROUND(SUM(cr.data_used_gb), 2) AS total_data_used_gb
FROM subscribers s
JOIN plans p ON p.plan_id = s.plan_id
JOIN call_records cr ON cr.subscriber_id = s.subscriber_id
GROUP BY s.subscriber_id, s.subscriber_name, p.plan_name, p.data_limit_gb
HAVING SUM(cr.data_used_gb) > p.data_limit_gb
ORDER BY total_data_used_gb DESC;

-- 3. Month-wise revenue
SELECT DATE_FORMAT(invoice_date, '%Y-%m') AS invoice_month,
       SUM(invoice_amount) AS total_revenue
FROM invoices
GROUP BY DATE_FORMAT(invoice_date, '%Y-%m')
ORDER BY invoice_month;

-- 4. Invoices overdue by more than 15 days (unpaid)
SELECT invoice_number, subscriber_id, due_date,
       DATEDIFF(CURRENT_DATE, due_date) AS days_overdue,
       invoice_amount
FROM invoices
WHERE paid_date IS NULL
  AND DATEDIFF(CURRENT_DATE, due_date) > 15
ORDER BY days_overdue DESC;

-- 5. Subscribers with no usage
SELECT s.subscriber_id, s.subscriber_name, s.circle
FROM subscribers s
LEFT JOIN call_records cr ON cr.subscriber_id = s.subscriber_id
WHERE cr.call_id IS NULL;

-- 6. ARPU by circle (revenue divided by subscriber count)
SELECT s.circle,
       ROUND(SUM(i.invoice_amount) / COUNT(DISTINCT s.subscriber_id), 2) AS arpu
FROM subscribers s
JOIN invoices i ON i.subscriber_id = s.subscriber_id
GROUP BY s.circle
ORDER BY arpu DESC;

-- 7. Plan popularity
SELECT p.plan_name, COUNT(s.subscriber_id) AS subscriber_count
FROM plans p
LEFT JOIN subscribers s ON s.plan_id = p.plan_id
GROUP BY p.plan_id, p.plan_name
ORDER BY subscriber_count DESC, p.plan_name;

-- 8. Top 10 data consumers
SELECT s.subscriber_name,
       ROUND(SUM(cr.data_used_gb), 2) AS total_data_used_gb
FROM subscribers s
JOIN call_records cr ON cr.subscriber_id = s.subscriber_id
GROUP BY s.subscriber_id, s.subscriber_name
ORDER BY total_data_used_gb DESC
LIMIT 10;

-- String/date functions: format invoice number and calculate due-date status
SELECT CONCAT('TEL-', SUBSTRING(invoice_number, 5)) AS formatted_invoice_number,
       DATE_FORMAT(due_date, '%d-%b-%Y') AS formatted_due_date,
       DATEDIFF(due_date, CURRENT_DATE) AS days_until_due,
       CASE
         WHEN paid_date IS NOT NULL THEN 'Paid'
         WHEN due_date < CURRENT_DATE THEN 'Overdue'
         ELSE 'Pending'
       END AS due_date_status
FROM invoices;

-- NULL effect on SUM and AVG for subscribers with missing usage rows
-- LEFT JOIN preserves subscribers who have no call records.
SELECT s.subscriber_name,
       SUM(cr.data_used_gb) AS data_sum_with_null,
       AVG(cr.data_used_gb) AS data_average_with_null,
       COALESCE(SUM(cr.data_used_gb), 0) AS data_sum_fixed,
       COALESCE(AVG(cr.data_used_gb), 0) AS data_average_fixed
FROM subscribers s
LEFT JOIN call_records cr ON cr.subscriber_id = s.subscriber_id
GROUP BY s.subscriber_id, s.subscriber_name;

-- Revenue per plan and circle using JOIN, GROUP BY and aggregate
SELECT p.plan_name, s.circle,
       SUM(i.invoice_amount) AS total_revenue
FROM plans p
JOIN subscribers s ON s.plan_id = p.plan_id
JOIN invoices i ON i.subscriber_id = s.subscriber_id
GROUP BY p.plan_id, p.plan_name, s.circle
ORDER BY p.plan_name, s.circle;
