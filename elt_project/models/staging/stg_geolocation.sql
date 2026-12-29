SELECT
        TRIM(geolocation_zip_code_prefix)::INT AS geolocation_zip_code_prefix,
        TRIM(geolocation_lat)::NUMERIC(30, 25) AS geolocation_lat,
        TRIM(geolocation_lng)::NUMERIC(30, 25) AS geolocation_lng,
        INITCAP(TRIM(geolocation_city))::VARCHAR(50) AS geolocation_city,
        UPPER(TRIM(geolocation_state))::VARCHAR(2) AS geolocation_state
    FROM {{ source('bronze', 'geolocation') }}