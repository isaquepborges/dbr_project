CREATE OR REFRESH MATERIALIZED VIEW `${medallion_catalog}`.`${silver_schema}`.franchises
AS
SELECT
  franchise_id,
  trim(franchise_name) AS franchise_name,
  trim(city) AS city,
  trim(state) AS state,
  CASE
    WHEN upper(trim(country)) = 'USA' THEN 'US'
    ELSE upper(trim(country))
  END AS country,
  latitude,
  longitude
FROM `${medallion_catalog}`.`${bronze_schema}`.franchises;
