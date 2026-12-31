-- Compare the plan before and after adding an index
EXPLAIN ANALYZE SELECT * FROM sales WHERE product_id = 4;

CREATE INDEX IF NOT EXISTS idx_sales_product ON sales(product_id);

EXPLAIN ANALYZE SELECT * FROM sales WHERE product_id = 4;

-- A view that only shows sales from Indian stores
CREATE OR REPLACE VIEW india_sales AS
SELECT s.sale_id, st.store_id, st.store_name, st.city,
       s.product_id, s.saledate, s.day_of_sale,
       s.quantity, s.sale, s.profit
FROM sales s
JOIN store st ON st.store_id = s.store_id
WHERE st.country = 'India';

SELECT store_name, SUM(profit) AS total_profit
FROM india_sales
GROUP BY store_name
ORDER BY total_profit DESC;
