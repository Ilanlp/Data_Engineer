-- depends_on: {{ ref('product') }}
-- depends_on: {{ ref('transaction') }}

{{
  config(
    materialized='external',
    location='{{ get_external_location("gold") }}'
  )
}}

WITH avg_quantity_per_category AS (
  SELECT
    categorie,
    AVG(transaction.quantity) AS avg_quantity
  FROM (
    SELECT
      UNNEST(categories) AS categorie,
      id
    FROM {{ get_ref('product', 'silver') }}
  ) product_2
  JOIN {{ get_ref('transaction', 'silver') }} AS transaction ON product_2.id = transaction.product_id
  GROUP BY categorie
)
SELECT *
FROM avg_quantity_per_category