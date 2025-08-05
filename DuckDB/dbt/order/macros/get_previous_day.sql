{% macro get_previous_day() %}

SELECT STRFTIME(TODAY() - INTERVAL 1 DAY, '%Y-%m-%d') AS previous_day

{% endmacro %}