# Apple Store Sales Analysis (PostgreSQL)

SQL analysis of 1,048,575 sales across 55 stores, 30 products and 9 countries, from January 2017 to December 2021.

## Tables

| Table | Rows | Key columns |
|---|---|---|
| store | 55 | store_id (PK), store_name, country, city |
| products | 30 | product_id (PK), product_name, category, price, launched_price, cogs |
| sales | 1,048,575 | sale_id (PK), store_id (FK), product_id (FK), saledate, quantity |

`docs/EDM.pgerd` is the table diagram. Open it with the ERD tool in pgAdmin.

## Files

| File | What it does |
|---|---|
| sql/01_create_tables.sql | Creates the three tables |
| sql/02_load_data.sql | Loads the CSV files (psql only) |
| sql/03_data_checks.sql | Checks row counts, missing values, dates and duplicates |
| sql/04_add_columns.sql | Adds sale, profit and day_of_sale |
| sql/05_analysis.sql | Nine business questions |
| sql/06_index_and_view.sql | Index test and a view for India |

## How to run

1. Create a database called `apple_store`.
2. Run `01_create_tables.sql`.
3. Load the CSV files in this order: store, products, sales. In pgAdmin, use Import/Export Data with Header turned on. With psql, run `02_load_data.sql` from this folder.
4. Run files 03 to 06 in order.

Tested on PostgreSQL 19.

## Results

- Total sales are 5.21 billion and total profit is 3.61 billion, a margin of 69.3%.
- Mac Pro makes 26.9% of all profit from about 3% of units.
- Desktops earn the most profit (35.4%). Smartphones have the highest sales, but a lower margin (55.0% against 83.6%).
- The UK makes 78% of profit because it has 43 of the 55 stores. Profit per store is close to equal in every country.
- Yearly sales barely move, between -1.18% and +0.55%.

## Limits of the data

- It looks like generated practice data, not real Apple figures. Sales are spread almost evenly, no month has sales after the 28th, and products such as iPhone 13 have sales from before they were released.
- The sales file is exactly as long as Excel allows, so it may have been cut off.
- Nine store names appear under more than one store_id, so results are grouped by store_id.
- Profit is price minus cogs. It leaves out rent, salaries, tax and discounts. The files don't name a currency.
