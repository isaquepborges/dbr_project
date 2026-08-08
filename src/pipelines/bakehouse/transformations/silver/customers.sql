CREATE OR REFRESH MATERIALIZED VIEW `${medallion_catalog}`.`${silver_schema}`.customers
AS
SELECT
  customer_id,
  upper(trim(first_name)) AS first_name,
  upper(trim(last_name)) AS last_name,
  lower(trim(email_address)) AS email_address,
  trim(phone_number) AS phone_number,
  trim(address) AS address,
  trim(city) AS city,
  CASE
    WHEN upper(trim(state)) = 'USA' THEN 'US'
    ELSE upper(trim(state))
  END AS state,
  CASE
    WHEN upper(trim(country)) = 'USA' THEN 'US'
    ELSE upper(trim(country))
  END AS country,
  trim(continent) AS continent,
  trim(postal_zip_code) AS postal_zip_code,
  lower(trim(gender)) AS gender
FROM `${medallion_catalog}`.`${bronze_schema}`.customers;
