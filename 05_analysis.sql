-- Run 04_add_columns.sql first.

-- Q1. What are the overall sales, profit and margin?
SELECT COUNT(*) AS orders, SUM(quantity) AS units,
       SUM(sale) AS total_sales, SUM(profit) AS total_profit,
       ROUND((100 * SUM(profit) / SUM(sale))::numeric, 1) AS margin_pct
FROM sales;

-- Q2. How do sales and profit compare by country?
--     Profit per store is included because the UK has 43 of the 55 stores.
SELECT st.country, COUNT(DISTINCT st.store_id) AS stores,
       SUM(s.sale) AS total_sales, SUM(s.profit) AS total_profit,
       ROUND((SUM(s.profit) / COUNT(DISTINCT st.store_id))::numeric, 0) AS profit_per_store
FROM sales s
JOIN store st ON st.store_id = s.store_id
GROUP BY st.country
ORDER BY total_profit DESC;

-- Q3. Which stores make the most profit?
SELECT st.store_id, st.store_name, st.city,
       SUM(s.profit) AS store_profit,
       RANK() OVER (ORDER BY SUM(s.profit) DESC) AS profit_rank
FROM sales s
JOIN store st ON st.store_id = s.store_id
GROUP BY st.store_id, st.store_name, st.city
ORDER BY profit_rank
LIMIT 10;

-- Q4. What are the top 3 products by profit in each country?
SELECT country, product_name, total_profit, rnk
FROM (
    SELECT st.country, p.product_name, SUM(s.profit) AS total_profit,
           DENSE_RANK() OVER (PARTITION BY st.country
                              ORDER BY SUM(s.profit) DESC) AS rnk
    FROM sales s
    JOIN store st   ON st.store_id = s.store_id
    JOIN products p ON p.product_id = s.product_id
    GROUP BY st.country, p.product_name
) ranked
WHERE rnk <= 3
ORDER BY country, rnk;

-- Q5. Which category earns the most, and which has the best margin?
SELECT p.category, SUM(s.sale) AS total_sales, SUM(s.profit) AS total_profit,
       ROUND((100 * SUM(s.profit) / SUM(s.sale))::numeric, 1) AS margin_pct,
       ROUND((100 * SUM(s.profit) / SUM(SUM(s.profit)) OVER ())::numeric, 1) AS share_of_profit
FROM sales s
JOIN products p ON p.product_id = s.product_id
GROUP BY p.category
ORDER BY total_profit DESC;

-- Q6. How did sales change year over year?
WITH yearly AS (
    SELECT EXTRACT(YEAR FROM saledate)::int AS yr, SUM(sale) AS total_sales
    FROM sales
    GROUP BY 1
)
SELECT yr, total_sales,
       ROUND((100 * (total_sales - LAG(total_sales) OVER (ORDER BY yr))
             / LAG(total_sales) OVER (ORDER BY yr))::numeric, 2) AS growth_pct
FROM yearly
ORDER BY yr;

-- Q7. Which day of the week sells the most?
SELECT day_of_sale, SUM(sale) AS total_sales
FROM sales
GROUP BY day_of_sale
ORDER BY total_sales DESC;

-- Q8. How do Budget, Mid-Range and Premium products compare?
SELECT CASE WHEN p.launched_price > 1500 THEN 'Premium'
            WHEN p.launched_price >= 500 THEN 'Mid-Range'
            ELSE 'Budget' END AS price_range,
       COUNT(DISTINCT p.product_id) AS products,
       SUM(s.quantity) AS units, SUM(s.profit) AS total_profit
FROM products p
JOIN sales s ON s.product_id = p.product_id
GROUP BY 1
ORDER BY total_profit DESC;

-- Q9. Which 5 products make the most profit overall?
SELECT p.product_name, SUM(s.profit) AS total_profit,
       ROUND((100 * SUM(s.profit) / SUM(SUM(s.profit)) OVER ())::numeric, 1) AS share_of_profit
FROM sales s
JOIN products p ON p.product_id = s.product_id
GROUP BY p.product_name
ORDER BY total_profit DESC
LIMIT 5;
