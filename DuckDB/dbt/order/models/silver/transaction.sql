{{
  config(
    materialized='external',
    location='{{ get_external_location("silver") }}'
  )
}}

WITH transaction AS (
  SELECT
    id,
    date_order,
    date_shipping,
    quantity,
    customer_id,
    product.id AS product_id
  FROM '{{ get_source("bronze", "orders") }}'
)
SELECT * FROM transaction