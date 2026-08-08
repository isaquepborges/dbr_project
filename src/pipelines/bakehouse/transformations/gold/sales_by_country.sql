CREATE OR REFRESH MATERIALIZED VIEW `${medallion_catalog}`.`${gold_schema}`.sales_by_country
AS
SELECT
  franchise_country AS country,
  SUM(total_price) AS total_sales,
  SUM(quantity) AS total_quantity,
  COUNT(*) AS transaction_count,
  AVG(total_price) AS avg_ticket
FROM `${medallion_catalog}`.`${silver_schema}`.transactions
GROUP BY franchise_country;
