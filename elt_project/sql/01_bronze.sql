-- Active: 1790175058178@@127.0.0.1@5432@olist
\set ON_ERROR_STOP on
SET client_encoding = 'UTF-8';


CREATE SCHEMA IF NOT EXISTS bronze;


CREATE TABLE IF NOT EXISTS bronze.customers(
    customer_id TEXT,
    customer_unique_id TEXT,
    customer_zip_code_prefix TEXT,
    customer_city TEXT,
    customer_state TEXT,
    _source_file TEXT DEFAULT 'customers.csv',
    _loaded_at TIMESTAMPTZ DEFAULT NOW()
);


CREATE TABLE IF NOT EXISTS bronze.geolocation(
    geolocation_zip_code_prefix TEXT,
    geolocation_lat TEXT,
    geolocation_lng TEXT,
    geolocation_city TEXT,
    geolocation_state TEXT,
    _source_file TEXT DEFAULT 'geolocation.csv',
    _loaded_at TIMESTAMPTZ DEFAULT NOW()
);


CREATE TABLE IF NOT EXISTS bronze.orders(
    order_id TEXT,
    customer_id TEXT,
    order_status TEXT,
    order_purchase_timestamp TEXT,
    order_approved_at TEXT,
    order_delivered_carrier_date TEXT,
    order_delivered_customer_date TEXT,
    order_estimated_delivery_date TEXT,
    _source_file TEXT DEFAULT 'orders.csv',
    _loaded_at TIMESTAMPTZ DEFAULT NOW()
);


CREATE TABLE IF NOT EXISTS bronze.products(
    product_id TEXT,
    product_category_name TEXT,
    product_name_length TEXT,
    product_description_length TEXT,
    product_photos_qty TEXT,
    product_weight_g TEXT,
    product_length_cm TEXT,
    product_height_cm TEXT,
    product_width_cm TEXT,
    _source_file TEXT DEFAULT 'products.csv',
    _loaded_at TIMESTAMPTZ DEFAULT NOW()
);


CREATE TABLE IF NOT EXISTS bronze.sellers(
    seller_id TEXT,
    seller_zip_code_prefix TEXT,
    seller_city TEXT,
    seller_state TEXT,
    _source_file TEXT DEFAULT 'sellers.csv',
    _loaded_at TIMESTAMPTZ DEFAULT NOW()
);


CREATE TABLE IF NOT EXISTS bronze.order_items(
    order_id TEXT,
    order_item_id TEXT,
    product_id TEXT,
    seller_id TEXT,
    shipping_limit_date TEXT,
    price TEXT,
    freight_value TEXT,
    _source_file TEXT DEFAULT 'order_items.csv',
    _loaded_at TIMESTAMPTZ DEFAULT NOW()
);


CREATE TABLE IF NOT EXISTS bronze.order_payments(
    order_id TEXT,
    payment_sequential TEXT,
    payment_type TEXT,
    payment_installments TEXT,
    payment_value TEXT,
    _source_file TEXT DEFAULT 'order_payments.csv',
    _loaded_at TIMESTAMPTZ DEFAULT NOW()
);


CREATE TABLE IF NOT EXISTS bronze.order_reviews(
    review_id TEXT,
    order_id TEXT,
    review_score TEXT,
    review_comment_title TEXT,
    review_comment_message TEXT,
    review_creation_date TEXT,
    review_answer_timestamp TEXT,
    _source_file TEXT DEFAULT 'order_reviews.csv',
    _loaded_at TIMESTAMPTZ DEFAULT NOW()
);


CREATE TABLE IF NOT EXISTS bronze.product_category_name_translation(
    product_category_name TEXT,
    product_category_name_english TEXT,
    _source_file TEXT DEFAULT 'product_category_name_translation.csv',
    _loaded_at TIMESTAMPTZ DEFAULT NOW()
);


BEGIN;

TRUNCATE
        bronze.customers,
        bronze.geolocation,
        bronze.orders,
        bronze.products,
        bronze.sellers,
        bronze.order_items,
        bronze.order_payments,
        bronze.order_reviews,
        bronze.product_category_name_translation;


\COPY bronze.customers (customer_id, customer_unique_id, customer_zip_code_prefix, customer_city, customer_state) FROM 'data/raw/customers.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

\COPY bronze.geolocation (geolocation_zip_code_prefix, geolocation_lat, geolocation_lng, geolocation_city, geolocation_state) FROM 'data/raw/geolocation.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

\COPY bronze.orders (order_id, customer_id, order_status, order_purchase_timestamp, order_approved_at, order_delivered_carrier_date, order_delivered_customer_date, order_estimated_delivery_date) FROM 'data/raw/orders.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

\COPY bronze.products (product_id, product_category_name, product_name_length, product_description_length, product_photos_qty, product_weight_g, product_length_cm, product_height_cm, product_width_cm) FROM 'data/raw/products.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

\COPY bronze.sellers (seller_id, seller_zip_code_prefix, seller_city, seller_state) FROM 'data/raw/sellers.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

\COPY bronze.order_items (order_id, order_item_id, product_id, seller_id, shipping_limit_date, price, freight_value) FROM 'data/raw/order_items.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

\COPY bronze.order_payments (order_id, payment_sequential, payment_type, payment_installments, payment_value) FROM 'data/raw/order_payments.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

\COPY bronze.order_reviews (review_id, order_id, review_score, review_comment_title, review_comment_message, review_creation_date, review_answer_timestamp) FROM 'data/raw/order_reviews.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

\COPY bronze.product_category_name_translation (product_category_name, product_category_name_english) FROM 'data/raw/product_category_name_translation.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

COMMIT;

