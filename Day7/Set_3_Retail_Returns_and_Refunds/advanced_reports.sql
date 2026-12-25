USE retail_returns_refunds;

-- 1 products with return rate above 10 percent
SELECT p.product_name,ROUND(100*COALESCE(r.returned,0)/NULLIF(s.sold,0),2) return_rate_pct FROM products p JOIN(SELECT product_id,SUM(quantity) sold FROM sales GROUP BY product_id)s ON s.product_id=p.product_id LEFT JOIN(SELECT sa.product_id,SUM(rt.return_quantity) returned FROM returns rt JOIN sales sa ON sa.sale_id=rt.sale_id GROUP BY sa.product_id)r ON r.product_id=p.product_id WHERE 100*COALESCE(r.returned,0)/NULLIF(s.sold,0)>10;
-- 2 customers with returns but no refund
SELECT DISTINCT c.customer_name FROM customers c JOIN sales s ON s.customer_id=c.customer_id JOIN returns r ON r.sale_id=s.sale_id WHERE NOT EXISTS(SELECT 1 FROM refunds f WHERE f.return_id=r.return_id);
-- 3 store with highest refund value
SELECT st.store_name,SUM(f.refund_amount) total_refund FROM stores st JOIN sales s ON s.store_id=st.store_id JOIN returns r ON r.sale_id=s.sale_id JOIN refunds f ON f.return_id=r.return_id GROUP BY st.store_id,st.store_name ORDER BY total_refund DESC LIMIT 1;
-- 4 employees and managers (self join)
SELECT e.employee_name employee,m.employee_name manager FROM employees e LEFT JOIN employees m ON m.employee_id=e.manager_id;
-- 5 returns with no refund
SELECT r.return_id,r.sale_id FROM returns r LEFT JOIN refunds f ON f.return_id=r.return_id WHERE f.refund_id IS NULL;
-- 6 NOT IN NULL pitfall: NULL in subquery can make NOT IN evaluate UNKNOWN; this example adds a nullable customer reference demonstration
SELECT c.customer_id,c.customer_name FROM customers c WHERE c.customer_id NOT IN(SELECT CAST(NULL AS UNSIGNED) UNION SELECT s.customer_id FROM sales s JOIN returns r ON r.sale_id=s.sale_id);
-- 7 correct with NOT EXISTS
SELECT c.customer_id,c.customer_name FROM customers c WHERE NOT EXISTS(SELECT 1 FROM sales s JOIN returns r ON r.sale_id=s.sale_id WHERE s.customer_id=c.customer_id);
-- 8 store refund total greater than ANY peer store in same region
SELECT st.store_name,st.region_id,SUM(f.refund_amount) store_refund FROM stores st JOIN sales s ON s.store_id=st.store_id JOIN returns r ON r.sale_id=s.sale_id JOIN refunds f ON f.return_id=r.return_id GROUP BY st.store_id,st.store_name,st.region_id HAVING SUM(f.refund_amount)>ANY(SELECT COALESCE(SUM(f2.refund_amount),0) FROM stores st2 LEFT JOIN sales s2 ON s2.store_id=st2.store_id LEFT JOIN returns r2 ON r2.sale_id=s2.sale_id LEFT JOIN refunds f2 ON f2.return_id=r2.return_id WHERE st2.region_id=st.region_id AND st2.store_id<>st.store_id GROUP BY st2.store_id);
-- 9 store refund total greater than ALL peer stores in same region
SELECT st.store_name,st.region_id,SUM(f.refund_amount) store_refund FROM stores st JOIN sales s ON s.store_id=st.store_id JOIN returns r ON r.sale_id=s.sale_id JOIN refunds f ON f.return_id=r.return_id GROUP BY st.store_id,st.store_name,st.region_id HAVING SUM(f.refund_amount)>ALL(SELECT COALESCE(SUM(f2.refund_amount),0) FROM stores st2 LEFT JOIN sales s2 ON s2.store_id=st2.store_id LEFT JOIN returns r2 ON r2.sale_id=s2.sale_id LEFT JOIN refunds f2 ON f2.return_id=r2.return_id WHERE st2.region_id=st.region_id AND st2.store_id<>st.store_id GROUP BY st2.store_id);
-- 10 nested subquery: store refunds above average store total
SELECT store_name,total_refund FROM(SELECT st.store_id,st.store_name,COALESCE(SUM(f.refund_amount),0) total_refund FROM stores st LEFT JOIN sales s ON s.store_id=st.store_id LEFT JOIN returns r ON r.sale_id=s.sale_id LEFT JOIN refunds f ON f.return_id=r.return_id GROUP BY st.store_id,st.store_name)x WHERE total_refund>(SELECT AVG(total_refund) FROM(SELECT COALESCE(SUM(f2.refund_amount),0) total_refund FROM stores st2 LEFT JOIN sales s2 ON s2.store_id=st2.store_id LEFT JOIN returns r2 ON r2.sale_id=s2.sale_id LEFT JOIN refunds f2 ON f2.return_id=r2.return_id GROUP BY st2.store_id)y);
