# Sales & Profitability Analysis

A Business Intelligence project: star schema, SQL analysis and DAX measures for Power BI.

> Data is **synthetic** (generated for learning purposes), amounts in TND.

## Business questions
- Which regions and categories drive sales?
- Which products are the most profitable?
- How do sales evolve from 2025 to 2026?

## Data model (star schema)
```mermaid
erDiagram
  dim_date ||--o{ fact_sales : date_id
  dim_product ||--o{ fact_sales : product_id
  dim_region ||--o{ fact_sales : region_id
```

## Key figures
| Orders | Total sales | Total profit | Margin |
|---|---|---|---|
| 2,000 | 2,000,270 | 484,994 | 24.2% |

## Key insights
- **Tunis** is the top region with 35% of sales.
- **Informatique** is the leading category with 53% of sales.
- **Laptop** generates the most profit (129,660 TND).
- Sales changed by +14.1% from 2025 to 2026.

These results come from synthetic data and do not describe a real market.

## Charts
![Monthly sales](charts/monthly_sales.svg)
![Sales by region](charts/sales_by_region.svg)
![Profit by product](charts/profit_by_product.svg)
![Sales by category](charts/sales_by_category.svg)

## Repository
- `data/`: fact and dimension tables (CSV)
- `sql/`: schema and analysis queries
- `powerbi/measures.dax`: DAX measures

## Use it in Power BI
1. Get data > Text/CSV, import the four files from `data/`.
2. Link each dimension to `fact_sales` on its ID.
3. Mark `dim_date` as date table and add the DAX measures.

## Next step
Build the interactive Power BI report (.pbix).
