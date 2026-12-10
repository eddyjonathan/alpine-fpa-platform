{#
  Adds a WHERE clause that keeps only recent rows, but ONLY when:
    1. we are running on the dev target (not CI, not production), AND
    2. the variable limit_dev_data is set to true (off by default).
  Otherwise it outputs nothing, and the model reads all the data.
#}
{% macro limit_data_in_dev(date_column, months=12) %}

    {% if target.name == 'dev' and var('limit_dev_data', false) %}
        where {{ date_column }} >= add_months(current_date(), -{{ months }})
    {% endif %}

{% endmacro %}