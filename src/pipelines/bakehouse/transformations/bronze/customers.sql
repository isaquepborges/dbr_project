CREATE OR REFRESH STREAMING TABLE `${medallion_catalog}`.`${bronze_schema}`.customers
AS
SELECT
  CAST(customerID AS STRING) AS customer_id,
  CAST(first_name AS STRING) AS first_name,
  CAST(last_name AS STRING) AS last_name,
  CAST(email_address AS STRING) AS email_address,
  CAST(phone_number AS STRING) AS phone_number,
  CAST(address AS STRING) AS address,
  CAST(city AS STRING) AS city,
  CAST(state AS STRING) AS state,
  CAST(country AS STRING) AS country,
  CAST(continent AS STRING) AS continent,
  CAST(postal_zip_code AS STRING) AS postal_zip_code,
  CAST(gender AS STRING) AS gender,
  current_timestamp() AS ingestion_ts,
  'samples.bakehouse.sales_customers' AS source_table,
  'bronze' AS layer
FROM STREAM(samples.bakehouse.sales_customers);
