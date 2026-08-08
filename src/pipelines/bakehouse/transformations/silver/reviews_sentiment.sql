CREATE OR REFRESH MATERIALIZED VIEW `${medallion_catalog}`.`${silver_schema}`.reviews_sentiment
AS
SELECT
  CAST(review_id AS STRING) AS review_id,
  CAST(customer_id AS STRING) AS customer_id,
  CAST(franchise_id AS STRING) AS franchise_id,
  CAST(rating AS INT) AS rating,
  trim(review_text) AS review_text,
  CAST(review_date AS DATE) AS review_date,
  CASE
    WHEN lower(trim(sentiment_raw)) IN ('positive', 'mixed', 'negative') THEN lower(trim(sentiment_raw))
    ELSE 'unknown'
  END AS sentiment
FROM (
  SELECT
    CAST(review_id AS STRING) AS review_id,
    CAST(customer_id AS STRING) AS customer_id,
    CAST(franchise_id AS STRING) AS franchise_id,
    CAST(rating AS INT) AS rating,
    CAST(review_text AS STRING) AS review_text,
    CAST(review_date AS TIMESTAMP) AS review_date,
    lower(trim(ai_analyze_sentiment(CAST(review_text AS STRING)))) AS sentiment_raw
  FROM `${medallion_catalog}`.`${bronze_schema}`.reviews
) r;
