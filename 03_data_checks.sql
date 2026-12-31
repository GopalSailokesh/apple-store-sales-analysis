-- 1. Row counts. Expected: 55, 30, 1048575
SELECT (SELECT COUNT(*) FROM store)    AS stores,
       (SELECT COUNT(*) FROM products) AS products,
       (SELECT COUNT(*) FROM sales)    AS sales;

-- 2. Missing values in sales. Expected: 0
SELECT COUNT(*) AS rows_with_nulls
FROM sales
WHERE store_id IS NULL OR product_id IS NULL
   OR saledate IS NULL OR quantity IS NULL;

-- 3. Date range and quantity range
SELECT MIN(saledate) AS first_sale, MAX(saledate) AS last_sale,
       MIN(quantity) AS min_qty,    MAX(quantity) AS max_qty
FROM sales;

-- 4. Products that cost more than they sell for. Expected: no rows
SELECT * FROM products WHERE cogs > price;

-- 5. Same store name and city under more than one store_id
SELECT store_name, city, COUNT(*) AS store_ids
FROM store
GROUP BY store_name, city
HAVING COUNT(*) > 1
ORDER BY store_ids DESC, store_name;
