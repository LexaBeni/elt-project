WITH cleaned AS (
    SELECT
    LPAD(TRIM(geolocation_zip_code_prefix), 5, '0') AS zip_code_prefix,
    TRIM(geolocation_lat)::NUMERIC AS lat,
    TRIM(geolocation_lng)::NUMERIC AS lng,
    {{ clean_city('geolocation_city') }} AS city,
    UPPER(TRIM(geolocation_state)) AS state
    FROM {{ source('bronze', 'geolocation') }}
)
SELECT
zip_code_prefix,
ROUND(AVG(lat), 6) AS lat,
ROUND(AVG(lng), 6) AS lng,
MODE() WITHIN GROUP (ORDER BY city) AS city,
MODE() WITHIN GROUP (ORDER BY state) AS state
FROM cleaned
GROUP BY zip_code_prefix