-- Adds sale, profit and day_of_sale to the sales table.
-- sale and profit use the current price, not launched_price.

ALTER TABLE sales ADD COLUMN IF NOT EXISTS sale        NUMERIC(12,2);
ALTER TABLE sales ADD COLUMN IF NOT EXISTS profit      NUMERIC(12,2);
ALTER TABLE sales ADD COLUMN IF NOT EXISTS day_of_sale VARCHAR(15);

-- FM removes the padding TO_CHAR adds, so no TRIM is needed later
UPDATE sales AS s
SET sale        = p.price * s.quantity,
    profit      = (p.price - p.cogs) * s.quantity,
    day_of_sale = TO_CHAR(s.saledate, 'FMDAY')
FROM products AS p
WHERE p.product_id = s.product_id;

VACUUM ANALYZE sales;
