WITH source AS (
    SELECT * FROM {{ source('raw_data', 'datos_clima') }}
)
SELECT ciudad AS nombre_ciudad, temperatura AS temperatura, clima AS clima FROM source
