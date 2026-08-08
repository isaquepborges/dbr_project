CREATE OR REFRESH STREAMING TABLE `${medallion_catalog}`.`${bronze_schema}`.suppliers
AS
SELECT
  CAST(supplierID AS STRING) AS supplier_id,
  CAST(name AS STRING) AS supplier_name,
  CAST(continent AS STRING) AS country,
  CAST(NULL AS STRING) AS contact_name,
  CAST(NULL AS STRING) AS email,
  current_timestamp() AS ingestion_ts,
  'samples.bakehouse.sales_suppliers' AS source_table,
  'bronze' AS layer
FROM STREAM(samples.bakehouse.sales_suppliers);
