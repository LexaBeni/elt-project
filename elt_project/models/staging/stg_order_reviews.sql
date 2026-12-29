SELECT 
        TRIM(review_id)::VARCHAR(32) AS review_id,
        TRIM(order_id)::VARCHAR(32) AS order_id,
        TRIM(review_score)::INT AS review_score,
        TRIM(review_comment_title)::VARCHAR(1024) AS review_comment_title,
        TRIM(review_comment_message)::TEXT AS review_comment_message,
        TRIM(review_creation_date)::TIMESTAMP AS review_creation_date,
        TRIM(review_answer_timestamp)::TIMESTAMP AS review_answer_timestamp
    FROM {{ source('bronze', 'order_reviews') }}