{% macro clasificacion_aire(indice_ica) %}
    case
        when {{ indice_ica }} <= 50 then 'Bueno'
        when {{ indice_ica }} > 50 and {{ indice_ica }} <= 100 then 'Moderado'
        else 'Dañino'
    end
{% endmacro %}