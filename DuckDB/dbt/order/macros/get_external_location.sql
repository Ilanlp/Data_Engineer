{% macro get_external_location(layer) %}

  {% set external_location_query %}

    {% if target.name == 'dev' %}

      SELECT
        CONCAT('{{ model.name }}', '.parquet') AS filename,
        CONCAT_WS('/', 'data', '{{ target.name }}', '{{ layer }}', filename)

    {% elif target.name == 'prod' %}

      WITH filename_cte AS (
        SELECT
          CONCAT(({{ get_previous_day() }}), '.parquet') AS filename
      )
      SELECT
        filename_cte.filename,
        CONCAT_WS('/', 'data', '{{ target.name }}', '{{ layer }}', '{{ model.name }}', filename)
      FROM filename_cte

    {% endif %}

  {% endset %}

  {% if execute %}

    {% set ext_loc_res = run_query(external_location_query) %}

    {% set external_location = ext_loc_res.columns[1].values()[0] %}

  {% endif %}

  {{ return(external_location) }}

{% endmacro %}