CREATE OR REFRESH MATERIALIZED VIEW `${medallion_catalog}`.`${gold_schema}`.daily_sales_by_franchise
AS
SELECT
  t.transaction_date,
  t.franchise_id,
  f.franchise_name,
  f.country AS franchise_country,
  f.city,
  SUM(t.total_price) AS total_sales,
  SUM(t.quantity) AS total_quantity,
  COUNT(*) AS transaction_count,
  AVG(t.total_price) AS avg_ticket
FROM `${medallion_catalog}`.`${silver_schema}`.transactions t
JOIN `${medallion_catalog}`.`${silver_schema}`.franchises f
  ON t.franchise_id = f.franchise_id
GROUP BY t.transaction_date, t.franchise_id, f.franchise_name, f.country, f.city;
