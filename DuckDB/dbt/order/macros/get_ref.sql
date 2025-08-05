{% macro get_ref(table, layer, is_seed='no') %}

  {% if target.name == 'dev' %}

    {{ return(ref(table)) }}

  {% elif target.name == 'prod' %}

    {% set ref_query %}

      {% if is_seed == 'yes' %}

        SELECT
          CONCAT('seeds/', '{{ table }}', '.csv')

      {% else %}

        WITH filename_cte AS (
          SELECT
            CONCAT(({{ get_previous_day() }}), '.parquet') AS filename
        )
        SELECT
          CONCAT_WS('/', 'data', '{{ target.name }}', '{{ layer }}', '{{ table }}', filename_cte.filename)
        FROM filename_cte

      {% endif %}

    {% endset %}

    {% if execute %}

      {% set ref_res = run_query(ref_query) %}

      {% set ref = ref_res.columns[0].values()[0] %}

    {% endif %}

  {% endif %}

  {{ return("'"~ ref ~"'") }}

{% endmacro %}