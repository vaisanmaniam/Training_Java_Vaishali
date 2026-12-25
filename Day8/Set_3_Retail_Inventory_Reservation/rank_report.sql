USE day8_retail_reservation;

-- Correlated subquery: products whose stock is below category average.
SELECT p.product_id,p.product_name,p.stock_quantity,c.category_name
FROM products p
JOIN categories c ON c.category_id=p.category_id
WHERE p.stock_quantity < (
 SELECT AVG(p2.stock_quantity)
 FROM products p2
 WHERE p2.category_id=p.category_id
);

-- CTE ranks products by sales within each category and returns top three.
WITH product_sales AS (
 SELECT p.product_id,p.product_name,p.category_id,
        SUM(sm.units_sold) AS total_units_sold
 FROM products p
 JOIN sales_monthly sm ON sm.product_id=p.product_id
 GROUP BY p.product_id,p.product_name,p.category_id
),
ranked_products AS (
 SELECT ps.*,
        ROW_NUMBER() OVER(
          PARTITION BY category_id
          ORDER BY total_units_sold DESC,product_id
        ) AS category_row_number
 FROM product_sales ps
)
SELECT c.category_name,r.product_name,r.total_units_sold,r.category_row_number
FROM ranked_products r
JOIN categories c ON c.category_id=r.category_id
WHERE r.category_row_number<=3
ORDER BY c.category_name,r.category_row_number;

-- LEAD and LAG show month-on-month sales change for each product.
WITH monthly_product_sales AS (
 SELECT product_id,sales_month,units_sold,sales_amount,
        LAG(sales_amount) OVER(
          PARTITION BY product_id ORDER BY sales_month
        ) AS previous_month_sales,
        LEAD(sales_amount) OVER(
          PARTITION BY product_id ORDER BY sales_month
        ) AS next_month_sales
 FROM sales_monthly
)
SELECT p.product_name,m.sales_month,m.sales_amount,m.previous_month_sales,
       m.sales_amount-m.previous_month_sales AS change_from_previous_month,
       m.next_month_sales
FROM monthly_product_sales m
JOIN products p ON p.product_id=m.product_id
ORDER BY p.product_name,m.sales_month;
