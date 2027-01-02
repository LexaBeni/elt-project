with cleaned as (
SELECT
LPAD(trim(geolocation_zip_code_prefix), 5, '0') as zip_code_prefix,
TRIM(geolocation_lat)::numeric as lat,
TRIM(geolocation_lng)::numeric as lng,
{{ clean_city('geolocation_city') }} as city,
UPPER(TRIM(geolocation_state)) as state
FROM{{ source('bronze', 'geolocation') }}
)
SELECT
zip_code_prefix,
ROUND(AVG(lat), 6) AS lat,
ROUND(AVG(lng), 6) AS lng,
MODE() within group (ORDER BY city) AS city,
MODE() within group (ORDER BY state) AS state
FROM cleaned GROUP BY zip_code_prefix