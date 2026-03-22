{{ config(materialized='table') }}

select
    clima.nombre_ciudad,
    clima.temperatura,
    aire.indice_ica,
    aire.particulas_pm25,
    {{ clasificacion_aire('aire.indice_ica') }} as categoria_calidad_aire
from {{ ref('stg_clima') }} clima
join {{ ref('stg_calidad_aire') }} aire
    on clima.nombre_ciudad = aire.nombre_ciudad