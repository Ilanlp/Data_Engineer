-- depends_on: {{ ref('product') }}
-- depends_on: {{ ref('transaction') }}

{{
  config(
    materialized='external',
    location='{{ get_external_location("gold") }}'
  )
}}

WITH avg_product_revenu AS (
  SELECT product.id, SUM(transaction.quantity * product.price) AS total_revenue
  FROM {{ get_ref('product', 'silver') }} AS product
  JOIN {{ get_ref('transaction', 'silver') }} AS transaction ON product.id = transaction.product_id
  GROUP BY product.id
)
SELECT *
FROM avg_product_revenu