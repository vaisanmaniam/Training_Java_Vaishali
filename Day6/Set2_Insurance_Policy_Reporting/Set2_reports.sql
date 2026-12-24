USE insurance_policy_reporting;

-- 1. Policies expiring in the next 30 days
SELECT policy_number, expiry_date,
       DATEDIFF(expiry_date,CURRENT_DATE) AS days_remaining
FROM policies
WHERE policy_status='ACTIVE'
AND expiry_date BETWEEN CURRENT_DATE AND DATE_ADD(CURRENT_DATE,INTERVAL 30 DAY)
ORDER BY expiry_date;

-- 2. Premium per product
SELECT pr.product_name,SUM(pm.premium_amount) AS total_premium
FROM products pr
JOIN policies po ON po.product_id=pr.product_id
JOIN premiums pm ON pm.policy_id=po.policy_id
GROUP BY pr.product_id,pr.product_name
ORDER BY total_premium DESC;

-- 3. Customers with more than one active policy
SELECT c.customer_name,COUNT(po.policy_id) AS active_policy_count
FROM customers c JOIN policies po ON po.customer_id=c.customer_id
WHERE po.policy_status='ACTIVE'
GROUP BY c.customer_id,c.customer_name
HAVING COUNT(po.policy_id)>1;

-- 4. Claim ratio per product (claim total / premium total * 100)
SELECT pr.product_name,
 ROUND(100*COALESCE(x.claim_total,0)/NULLIF(x.premium_total,0),2) AS claim_ratio_percent
FROM products pr
JOIN (
 SELECT po.product_id,SUM(pm.premium_amount) AS premium_total,
        SUM(COALESCE(ct.claim_total,0)) AS claim_total
 FROM policies po
 JOIN premiums pm ON pm.policy_id=po.policy_id
 LEFT JOIN (
   SELECT policy_id,SUM(claim_amount) AS claim_total
   FROM claims GROUP BY policy_id
 ) ct ON ct.policy_id=po.policy_id
 GROUP BY po.product_id
) x ON x.product_id=pr.product_id
ORDER BY claim_ratio_percent DESC;

-- 5. Policies without claims
SELECT po.policy_number,c.customer_name,pr.product_name
FROM policies po
JOIN customers c ON c.customer_id=po.customer_id
JOIN products pr ON pr.product_id=po.product_id
LEFT JOIN claims cl ON cl.policy_id=po.policy_id
WHERE cl.claim_id IS NULL;

-- 6. Average premium by age band
SELECT
 CASE
  WHEN TIMESTAMPDIFF(YEAR,c.date_of_birth,CURRENT_DATE)<30 THEN 'Under 30'
  WHEN TIMESTAMPDIFF(YEAR,c.date_of_birth,CURRENT_DATE) BETWEEN 30 AND 44 THEN '30-44'
  WHEN TIMESTAMPDIFF(YEAR,c.date_of_birth,CURRENT_DATE) BETWEEN 45 AND 59 THEN '45-59'
  ELSE '60 and above'
 END AS age_band,
 ROUND(AVG(pm.premium_amount),2) AS average_premium
FROM customers c
JOIN policies po ON po.customer_id=c.customer_id
JOIN premiums pm ON pm.policy_id=po.policy_id
GROUP BY age_band;

-- 7. Monthly new policies
SELECT DATE_FORMAT(start_date,'%Y-%m') AS policy_month,COUNT(*) AS new_policy_count
FROM policies GROUP BY DATE_FORMAT(start_date,'%Y-%m')
ORDER BY policy_month;

-- 8. Top 5 agents by premium
SELECT a.agent_name,SUM(pm.premium_amount) AS total_premium
FROM agents a
JOIN policies po ON po.agent_id=a.agent_id
JOIN premiums pm ON pm.policy_id=po.policy_id
GROUP BY a.agent_id,a.agent_name
ORDER BY total_premium DESC LIMIT 5;

-- Additional CROSS JOIN demonstration
SELECT pr.product_name,s.policy_status
FROM products pr
CROSS JOIN (
 SELECT 'ACTIVE' AS policy_status
 UNION ALL SELECT 'EXPIRED'
 UNION ALL SELECT 'CANCELLED'
) s
ORDER BY pr.product_name,s.policy_status;

-- String/date functions: masked policy number and due-date status
SELECT CONCAT('****',SUBSTRING(policy_number,-4)) AS masked_policy_number,
 DATE_FORMAT(expiry_date,'%d-%b-%Y') AS formatted_expiry_date,
 DATEDIFF(expiry_date,CURRENT_DATE) AS days_to_expiry,
 CASE WHEN expiry_date<CURRENT_DATE THEN 'Expired'
      WHEN expiry_date<=DATE_ADD(CURRENT_DATE,INTERVAL 30 DAY) THEN 'Due within 30 days'
      ELSE 'Not yet due' END AS due_date_status
FROM policies;

-- Products with claim ratio above 60 percent
SELECT pr.product_name,
 ROUND(100*COALESCE(x.claim_total,0)/NULLIF(x.premium_total,0),2) AS claim_ratio_percent
FROM products pr
JOIN (
 SELECT po.product_id,SUM(pm.premium_amount) AS premium_total,
        SUM(COALESCE(ct.claim_total,0)) AS claim_total
 FROM policies po
 JOIN premiums pm ON pm.policy_id=po.policy_id
 LEFT JOIN (
   SELECT policy_id,SUM(claim_amount) AS claim_total
   FROM claims GROUP BY policy_id
 ) ct ON ct.policy_id=po.policy_id
 GROUP BY po.product_id
) x ON x.product_id=pr.product_id
GROUP BY pr.product_id,pr.product_name,x.claim_total,x.premium_total
HAVING claim_ratio_percent>60;
