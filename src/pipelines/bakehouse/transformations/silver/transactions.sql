CREATE OR REFRESH MATERIALIZED VIEW `${medallion_catalog}`.`${silver_schema}`.transactions
AS
SELECT
  CAST(t.transaction_id AS STRING) AS transaction_id,
  CAST(t.customer_id AS STRING) AS customer_id,
  CAST(t.franchise_id AS STRING) AS franchise_id,
  CAST(t.transaction_datetime AS TIMESTAMP) AS transaction_datetime,
  CAST(t.transaction_datetime AS DATE) AS transaction_date,
  YEAR(CAST(t.transaction_datetime AS TIMESTAMP)) AS transaction_year,
  MONTH(CAST(t.transaction_datetime AS TIMESTAMP)) AS transaction_month,
  DAY(CAST(t.transaction_datetime AS TIMESTAMP)) AS transaction_day,
  trim(t.product) AS product,
  CAST(t.quantity AS INT) AS quantity,
  CAST(t.unit_price AS DECIMAL(10, 2)) AS unit_price,
  CAST(t.total_price AS DECIMAL(10, 2)) AS total_price,
  upper(trim(t.payment_method)) AS payment_method,
  CAST(c.customer_id AS STRING) AS customer_key,
  CAST(f.franchise_id AS STRING) AS franchise_key,
  c.country AS customer_country,
  f.country AS franchise_country,
  c.city AS customer_city,
  f.city AS franchise_city
FROM `${medallion_catalog}`.`${bronze_schema}`.transactions t
LEFT JOIN `${medallion_catalog}`.`${silver_schema}`.customers c
  ON t.customer_id = c.customer_id
LEFT JOIN `${medallion_catalog}`.`${silver_schema}`.franchises f
  ON t.franchise_id = f.franchise_id;
