-- Run inside an empty database called apple_store.
-- store and products come first because sales points to both.

CREATE TABLE store (
    store_id   INT PRIMARY KEY,
    store_name VARCHAR(35) NOT NULL,
    country    VARCHAR(25) NOT NULL,
    city       VARCHAR(35)
);

CREATE TABLE products (
    product_id     INT PRIMARY KEY,
    product_name   VARCHAR(35) NOT NULL,
    category       VARCHAR(35),
    price          NUMERIC(10,2),
    launched_price NUMERIC(10,2),
    cogs           NUMERIC(10,2)      -- cost of one unit
);

CREATE TABLE sales (
    sale_id    INT PRIMARY KEY,
    store_id   INT NOT NULL REFERENCES store(store_id),
    product_id INT NOT NULL REFERENCES products(product_id),
    saledate   DATE NOT NULL,
    quantity   INT NOT NULL
);
