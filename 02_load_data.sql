-- For psql only. Run it from the main project folder so the paths work:
--   psql -U postgres -d apple_store -f sql/02_load_data.sql
-- In pgAdmin use Import/Export Data on each table instead (Header on).

\copy store    FROM 'data/applestore.csv'         WITH (FORMAT csv, HEADER, ENCODING 'UTF8')
\copy products FROM 'data/apple_products_csv.csv' WITH (FORMAT csv, HEADER, ENCODING 'UTF8')
\copy sales    FROM 'data/sales_data.csv'         WITH (FORMAT csv, HEADER, ENCODING 'UTF8')
