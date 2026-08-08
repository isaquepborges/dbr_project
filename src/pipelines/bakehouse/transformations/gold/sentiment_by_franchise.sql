CREATE OR REFRESH MATERIALIZED VIEW `${medallion_catalog}`.`${gold_schema}`.sentiment_by_franchise
AS
SELECT
  rs.franchise_id,
  f.franchise_name,
  rs.sentiment,
  COUNT(*) AS review_count
FROM `${medallion_catalog}`.`${silver_schema}`.reviews_sentiment rs
LEFT JOIN `${medallion_catalog}`.`${silver_schema}`.franchises f
  ON rs.franchise_id = f.franchise_id
GROUP BY rs.franchise_id, f.franchise_name, rs.sentiment;
