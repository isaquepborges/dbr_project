CREATE OR REFRESH STREAMING TABLE `${medallion_catalog}`.`${bronze_schema}`.reviews
AS
SELECT
  CAST(new_id AS STRING) AS review_id,
  CAST(NULL AS STRING) AS customer_id,
  CAST(franchiseID AS STRING) AS franchise_id,
  CAST(NULL AS INT) AS rating,
  CAST(review AS STRING) AS review_text,
  CAST(review_date AS TIMESTAMP) AS review_date,
  current_timestamp() AS ingestion_ts,
  'samples.bakehouse.media_customer_reviews' AS source_table,
  'bronze' AS layer
FROM STREAM(samples.bakehouse.media_customer_reviews);
