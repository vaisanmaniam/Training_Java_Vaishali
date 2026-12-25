USE logistics_shipment_analysis;

-- 1 delayed shipments with carrier
SELECT sh.shipment_id,ca.carrier_name,DATEDIFF(sh.actual_delivery,sh.expected_delivery) delay_days FROM shipments sh JOIN carriers ca ON ca.carrier_id=sh.carrier_id WHERE sh.actual_delivery IS NOT NULL AND DATEDIFF(sh.actual_delivery,sh.expected_delivery)>2;
-- 2 hubs with no outbound shipments
SELECT h.hub_name FROM hubs h LEFT JOIN shipments sh ON sh.origin_hub_id=h.hub_id WHERE sh.shipment_id IS NULL;
-- 3 employees and supervisors: self join
SELECT e.employee_name employee,s.employee_name supervisor FROM employees e LEFT JOIN employees s ON s.employee_id=e.supervisor_id;
-- 4 customers who shipped to every hub (IN)
SELECT customer_id,customer_name FROM customers WHERE customer_id IN(SELECT customer_id FROM shipments GROUP BY customer_id HAVING COUNT(DISTINCT destination_hub_id)=(SELECT COUNT(*) FROM hubs));
-- 5 carriers with average delay above at least one carrier average (ANY)
SELECT ca.carrier_name,AVG(DATEDIFF(sh.actual_delivery,sh.expected_delivery)) avg_delay FROM carriers ca JOIN shipments sh ON sh.carrier_id=ca.carrier_id WHERE sh.actual_delivery IS NOT NULL GROUP BY ca.carrier_id,ca.carrier_name HAVING AVG(DATEDIFF(sh.actual_delivery,sh.expected_delivery))>ANY(SELECT AVG(DATEDIFF(actual_delivery,expected_delivery)) FROM shipments WHERE actual_delivery IS NOT NULL GROUP BY carrier_id);
-- 6 shipping cost greater than ALL carrier 1 costs
SELECT shipment_id,shipping_cost FROM shipments WHERE shipping_cost>ALL(SELECT shipping_cost FROM shipments WHERE carrier_id=1);
-- 7 shipments with no delivery event (NOT EXISTS)
SELECT sh.shipment_id FROM shipments sh WHERE NOT EXISTS(SELECT 1 FROM delivery_events de WHERE de.shipment_id=sh.shipment_id);
-- 8 customers with multiple destination hubs (EXISTS)
SELECT c.customer_name FROM customers c WHERE EXISTS(SELECT 1 FROM shipments sh WHERE sh.customer_id=c.customer_id GROUP BY sh.customer_id HAVING COUNT(DISTINCT destination_hub_id)>1);
-- 9 rewrite #8 as JOIN
SELECT c.customer_name FROM customers c JOIN shipments sh ON sh.customer_id=c.customer_id GROUP BY c.customer_id,c.customer_name HAVING COUNT(DISTINCT sh.destination_hub_id)>1;
-- 10 nested subquery: second highest shipping cost per origin hub
SELECT h.hub_name,(SELECT MAX(a.shipping_cost) FROM shipments a WHERE a.origin_hub_id=h.hub_id AND a.shipping_cost<(SELECT MAX(b.shipping_cost) FROM shipments b WHERE b.origin_hub_id=h.hub_id)) second_highest_cost FROM hubs h;
