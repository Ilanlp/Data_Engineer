{% macro get_source(layer, table) %}

  {% set source_prefix_query %}

    SELECT REGEXP_REPLACE({{ source(layer, table) }}, 'target', '{{ target.name }}') AS source_prefix

  {% endset %}

  {% if execute %}

    {% set source_prefix_res = run_query(source_prefix_query) %}

    {% set source_prefix = source_prefix_res.columns[0].values()[0] %}

  {% endif %}

  {% set source_query %}

    {% if target.name == 'prod' %}

      SELECT CONCAT('{{ source_prefix }}', '/', ({{ get_previous_day() }}), '.json') AS source

    {% else %}

      SELECT CONCAT('{{ source_prefix }}', '.json') AS source

    {% endif %}

  {% endset %}

  {% if execute %}

    {% set source_res = run_query(source_query) %}

    {% set source = source_res.columns[0].values()[0] %}

  {% endif %}

  {{ return(source) }}

{% endmacro %}