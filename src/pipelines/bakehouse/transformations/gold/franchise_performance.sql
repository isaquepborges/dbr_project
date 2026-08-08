CREATE OR REFRESH MATERIALIZED VIEW `${medallion_catalog}`.`${gold_schema}`.franchise_performance
AS
SELECT
  f.franchise_id,
  f.franchise_name,
  f.city,
  f.state,
  f.country,
  f.latitude,
  f.longitude,
  SUM(t.total_price) AS total_sales,
  SUM(t.quantity) AS total_quantity,
  COUNT(*) AS transaction_count,
  COUNT(DISTINCT t.transaction_id) AS order_count,
  AVG(t.total_price) AS avg_ticket
FROM `${medallion_catalog}`.`${silver_schema}`.transactions t
JOIN `${medallion_catalog}`.`${silver_schema}`.franchises f
  ON t.franchise_id = f.franchise_id
GROUP BY f.franchise_id, f.franchise_name, f.city, f.state, f.country, f.latitude, f.longitude;
