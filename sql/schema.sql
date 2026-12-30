CREATE TABLE dim_product(product_id INT PRIMARY KEY, product VARCHAR(50), category VARCHAR(50), unit_price DECIMAL(10,2), unit_cost DECIMAL(10,2));
CREATE TABLE dim_region(region_id INT PRIMARY KEY, region VARCHAR(50));
CREATE TABLE dim_date(date_id INT PRIMARY KEY, date DATE, year INT, quarter INT, month INT);
CREATE TABLE fact_sales(sale_id INT PRIMARY KEY, date_id INT REFERENCES dim_date(date_id), product_id INT REFERENCES dim_product(product_id), region_id INT REFERENCES dim_region(region_id), quantity INT, discount DECIMAL(4,2), sales DECIMAL(12,2), cost DECIMAL(12,2), profit DECIMAL(12,2));
