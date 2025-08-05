-- depends_on: {{ ref('product') }}
-- depends_on: {{ ref('transaction') }}

{{
  config(
    materialized='external',
    location='{{ get_external_location("gold") }}'
  )
}}

WITH quantity_per_customer AS (
    SELECT
      customer_id,
      COUNT(id) AS quantity
      FROM {{ get_ref('transaction', 'silver') }}
      GROUP BY customer_id, id
), avg_quantity_per_customer AS (
  SELECT
    customer_id,
    AVG(quantity) AS avg_quantity
  FROM quantity_per_customer
  GROUP BY customer_id
)
SELECT *
FROM avg_quantity_per_customer