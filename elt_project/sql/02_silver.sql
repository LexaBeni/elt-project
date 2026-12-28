-- Active: 1790175058178@@127.0.0.1@5432@olist
\set ON_ERROR_STOP on
SET client_encoding = 'UTF-8';


CREATE SCHEMA IF NOT EXISTS silver;


CREATE VIEW silver.customers AS(
    SELECT 
        TRIM(customer_id)::VARCHAR(32) AS customer_id,
        TRIM(customer_unique_id)::VARCHAR(32) AS customer_unique_id,
        TRIM(customer_zip_code_prefix)::INT AS customer_zip_code_prefix,
        INITCAP(TRIM(customer_city))::VARCHAR(50) AS customer_city,
        UPPER(TRIM(customer_state))::VARCHAR(2) AS customer_state
    FROM bronze.customers
);


CREATE VIEW silver.geolocation AS(
    SELECT
        TRIM(geolocation_zip_code_prefix)::INT AS geolocation_zip_code_prefix,
        TRIM(geolocation_lat)::NUMERIC(30, 25) AS geolocation_lat,
        TRIM(geolocation_lng)::NUMERIC(30, 25) AS geolocation_lng,
        INITCAP(TRIM(geolocation_city))::VARCHAR(50) AS geolocation_city,
        UPPER(TRIM(geolocation_state))::VARCHAR(2) AS geolocation_state
    FROM bronze.geolocation
);


CREATE VIEW silver.orders AS(
    SELECT
        TRIM(order_id)::VARCHAR(32) AS order_id,
        TRIM(customer_id)::VARCHAR(32) AS customer_id,
        TRIM(order_status)::VARCHAR(20) AS order_status,
        TRIM(order_purchase_timestamp)::TIMESTAMP AS order_purchase_timestamp,
        TRIM(order_approved_at)::TIMESTAMP AS order_approved_at,
        TRIM(order_delivered_carrier_date)::TIMESTAMP AS order_delivered_carrier_date,
        TRIM(order_delivered_customer_date)::TIMESTAMP AS order_delivered_customer_date,
        TRIM(order_estimated_delivery_date)::TIMESTAMP AS order_estimated_delivery_date
    FROM bronze.orders
);


CREATE VIEW silver.products AS(
    SELECT 
        TRIM(product_id)::VARCHAR(32) AS product_id,
        TRIM(product_category_name)::VARCHAR(50) AS product_category_name,
        TRIM(product_name_lenght)::INT AS product_name_length,
        TRIM(product_description_length)::INT AS product_description_length,
        TRIM(product_photos_qty)::INT AS product_photos_qty,
        TRIM(product_weight_g)::INT AS product_weight_g,
        TRIM(product_length_cm)::INT AS product_length_cm,
        TRIM(product_height_cm)::INT AS product_height_cm,
        TRIM(product_width_cm)::INT AS product_width_cm
    FROM bronze.products
);


CREATE VIEW silver.sellers AS(
    SELECT 
        TRIM(seller_id)::VARCHAR(32) AS seller_id,
        TRIM(seller_zip_code_prefix)::INT AS seller_zip_code_prefix,
        INITCAP(TRIM(seller_city))::VARCHAR(50) AS seller_city,
        UPPER(TRIM(seller_state))::VARCHAR(2) AS seller_state
    FROM bronze.sellers
);


CREATE VIEW silver.order_items AS(
    SELECT 
        TRIM(order_id)::VARCHAR(32) AS order_id,
        TRIM(order_item_id)::INT AS order_item_id,
        TRIM(product_id)::VARCHAR(32) AS product_id,
        TRIM(seller_id)::VARCHAR(32) AS seller_id,
        TRIM(shipping_limit_date)::TIMESTAMP AS shipping_limit_date,
        TRIM(price)::NUMERIC(10, 2) AS price,
        TRIM(freight_value)::NUMERIC(10, 2) AS freight_value
    FROM bronze.order_items
);


CREATE VIEW silver.order_payments AS(
    SELECT
        TRIM(order_id)::VARCHAR(32) AS order_id,
        TRIM(payment_sequential)::INT AS payment_sequential,
        TRIM(payment_type)::VARCHAR(45) AS payment_type,
        TRIM(payment_installments)::INT AS payment_installments,
        TRIM(payment_value)::NUMERIC(10, 2) AS payment_value
    FROM bronze.order_payments
);


CREATE VIEW silver.order_reviews AS(
    SELECT 
        TRIM(review_id)::VARCHAR(32) AS review_id,
        TRIM(order_id)::VARCHAR(32) AS order_id,
        TRIM(review_score)::INT AS review_score,
        TRIM(review_comment_title)::VARCHAR(1024) AS review_comment_title,
        TRIM(review_comment_message)::TEXT AS review_comment_message,
        TRIM(review_creation_date)::TIMESTAMP AS review_creation_date,
        TRIM(review_answer_timestamp)::TIMESTAMP AS review_answer_timestamp
    FROM bronze.order_reviews
);


CREATE VIEW silver.product_category_name_translation AS(
    SELECT
        TRIM(product_category_name)::VARCHAR(50) AS product_category_name,
        TRIM(product_category_name_english)::VARCHAR(50) AS product_category_name_english
    FROM bronze.product_category_name_translation
);
