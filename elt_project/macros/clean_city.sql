{% macro clean_city(column_name) %}
    initcap(translate(lower(trim({{ column_name }})),
    'áàâãäéèêëíìîïóòôõöúùûüç', 'aaaaaeeeeiiiiooooouuuuc'))
{% endmacro %}