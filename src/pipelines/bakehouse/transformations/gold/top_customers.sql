CREATE OR REFRESH MATERIALIZED VIEW `${medallion_catalog}`.`${gold_schema}`.top_customers
AS
SELECT
  customer_id,
  first_name,
  last_name,
  customer_country,
  total_spend,
  total_quantity,
  transaction_count,
  avg_ticket,
  ROW_NUMBER() OVER (ORDER BY total_spend DESC) AS customer_rank
FROM (
  SELECT
    t.customer_id,
    c.first_name,
    c.last_name,
    c.country AS customer_country,
    SUM(t.total_price) AS total_spend,
    SUM(t.quantity) AS total_quantity,
    COUNT(*) AS transaction_count,
    AVG(t.total_price) AS avg_ticket
  FROM `${medallion_catalog}`.`${silver_schema}`.transactions t
  LEFT JOIN `${medallion_catalog}`.`${silver_schema}`.customers c
    ON t.customer_id = c.customer_id
  GROUP BY t.customer_id, c.first_name, c.last_name, c.country
) ranked;
