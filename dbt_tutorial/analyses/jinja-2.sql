{%- set apple = ["gala", "fuji", "honeycrisp"] -%}
{% for i in apple %}
    {% if i != "fuji" %}
        {{ i }}
    {%else%}
        I hate {{i}}
    {% endif %}
{% endfor %}
