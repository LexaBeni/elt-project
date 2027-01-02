-- Active: 1790175047279@@127.0.0.1@5432@elt_project
SELECT
geolocation_zip_code_prefix,
COUNT(*) AS total_rows,
COUNT(DISTINCT geolocation_city) AS distinct_cities,
ARRAY_AGG(DISTINCT geolocation_city) AS city_variants
FROM bronze.geolocation
GROUP BY geolocation_zip_code_prefix
HAVING COUNT(DISTINCT geolocation_city) > 1
ORDER BY total_rows DESC limit 20;
