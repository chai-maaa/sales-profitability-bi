-- Sales and profit by region
SELECT r.region, SUM(f.sales) AS sales, SUM(f.profit) AS profit
FROM fact_sales f JOIN dim_region r ON r.region_id=f.region_id
GROUP BY r.region ORDER BY sales DESC;

-- Margin by category
SELECT p.category, ROUND(100.0*SUM(f.profit)/SUM(f.sales),2) AS margin_pct
FROM fact_sales f JOIN dim_product p ON p.product_id=f.product_id
GROUP BY p.category ORDER BY margin_pct DESC;

-- Monthly trend
SELECT d.year, d.month, SUM(f.sales) AS sales
FROM fact_sales f JOIN dim_date d ON d.date_id=f.date_id
GROUP BY d.year, d.month ORDER BY d.year, d.month;
