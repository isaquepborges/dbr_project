CREATE OR REFRESH MATERIALIZED VIEW `${medallion_catalog}`.`${gold_schema}`.sales_by_product
AS
SELECT
  product,
  SUM(total_price) AS total_sales,
  SUM(quantity) AS total_quantity,
  COUNT(*) AS transaction_count,
  AVG(total_price) AS avg_price
FROM `${medallion_catalog}`.`${silver_schema}`.transactions
GROUP BY product;
