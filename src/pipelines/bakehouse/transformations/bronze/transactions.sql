CREATE OR REFRESH STREAMING TABLE `${medallion_catalog}`.`${bronze_schema}`.transactions
AS
SELECT
  CAST(transactionID AS STRING) AS transaction_id,
  CAST(customerID AS STRING) AS customer_id,
  CAST(franchiseID AS STRING) AS franchise_id,
  CAST(dateTime AS TIMESTAMP) AS transaction_datetime,
  CAST(product AS STRING) AS product,
  CAST(quantity AS INT) AS quantity,
  CAST(unitPrice AS DECIMAL(10,2)) AS unit_price,
  CAST(totalPrice AS DECIMAL(10,2)) AS total_price,
  CAST(paymentMethod AS STRING) AS payment_method,
  CAST(cardNumber AS STRING) AS card_number,
  current_timestamp() AS ingestion_ts,
  'samples.bakehouse.sales_transactions' AS source_table,
  'bronze' AS layer
FROM STREAM(samples.bakehouse.sales_transactions);
