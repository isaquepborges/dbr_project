CREATE OR REFRESH STREAMING TABLE `${medallion_catalog}`.`${bronze_schema}`.franchises
AS
SELECT
  CAST(franchiseID AS STRING) AS franchise_id,
  CAST(name AS STRING) AS franchise_name,
  CAST(city AS STRING) AS city,
  CAST(district AS STRING) AS state,
  CAST(country AS STRING) AS country,
  CAST(latitude AS DOUBLE) AS latitude,
  CAST(longitude AS DOUBLE) AS longitude,
  current_timestamp() AS ingestion_ts,
  'samples.bakehouse.sales_franchises' AS source_table,
  'bronze' AS layer
FROM STREAM(samples.bakehouse.sales_franchises);
