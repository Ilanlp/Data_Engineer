{{
  config(
    materialized='external',
    location='{{ get_external_location("silver") }}'
  )
}}

WITH bronze_product AS (
  SELECT
    product.id AS id,
    product.categories AS categories,
    product.price AS price,
    product.weight AS weight,
    date_order AS modification_date
  FROM '{{ get_source('bronze', 'orders') }}'
),
product_transformed AS (
  SELECT
    id,
    REGEXP_SPLIT_TO_ARRAY(REGEXP_REPLACE(categories, ' ', '', 'g'), '\|') AS categories_list,
    TRY_CAST(REGEXP_EXTRACT(price, '[0-9. ]+', 0) AS DOUBLE) AS price,
    TRIM(REGEXP_REPLACE(price, '[0-9.]+', '')) AS price_unit,
    TRY_CAST(REGEXP_EXTRACT(weight, '[0-9. ]+', 0) AS DOUBLE) AS weight,
    TRIM(REGEXP_REPLACE(weight, '[0-9.]+', '')) AS weight_unit,
    modification_date
  FROM bronze_product
  WHERE (id, modification_date) IN (
    SELECT
      (id, MAX(modification_date))
    FROM bronze_product
    GROUP BY id
  )
),
product AS (
  SELECT
    id,
    categories_list AS categories,
    CASE
      WHEN price_unit IN (SELECT "from" FROM {{ get_ref('exchange_rates', 'None', 'yes') }})
        THEN ROUND(price * (SELECT rate FROM {{ get_ref('exchange_rates', 'None', 'yes') }} AS exchange_rates WHERE price_unit = exchange_rates.from), 2)
      ELSE NULL
      END AS price,
    CASE
      WHEN weight_unit IN (SELECT "from" FROM {{ get_ref('weight_conversions', 'None', 'yes') }})
        THEN ROUND(weight * (SELECT rate FROM {{ get_ref('weight_conversions', 'None', 'yes') }} AS weight_conversions WHERE weight_unit = weight_conversions.from), 2)
      ELSE NULL
      END AS weight,
    modification_date
  FROM product_transformed
)
SELECT *
FROM product