WITH cleaned AS (
    SELECT
    TRIM(review_id) AS review_id,
    TRIM(order_id) AS order_id,
    {{ clean_text('review_score') }}::INT AS review_score,
    {{ clean_text('review_comment_title') }} AS review_comment_title,
    {{ clean_text('review_comment_message') }} AS review_comment_message,
    {{ clean_text('review_creation_date') }}::TIMESTAMP AS review_created_at,
    {{ clean_text('review_answer_timestamp') }}::TIMESTAMP AS review_answered_at
    FROM {{ source('bronze', 'order_reviews') }}
),
ranked AS (
    SELECT *, ROW_NUMBER() OVER (PARTITION BY order_id ORDER BY review_answered_at DESC NULLS LAST, review_created_at DESC NULLS LAST, review_id) AS rn
    FROM cleaned
)
SELECT
review_id,
order_id,
review_score,
review_comment_title,
review_comment_message,
review_created_at,
review_answered_at
FROM ranked
WHERE rn = 1