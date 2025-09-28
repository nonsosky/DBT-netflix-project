{{ config( materialized = 'table') }}

WITH fct_ratings AS (
    SELECT * FROM {{ ref('fact_ratings') }}
),

seed_movie AS (
    SELECT * FROM {{ ref('seed_movie_release_dates') }}
)

SELECT
    f.*,
    CASE
        WHEN s.release_date IS NULL THEN 'Unknown'
        ELSE 'Known'
    END AS release_info_availability
FROM fct_ratings f
LEFT JOIN seed_movie s ON f.movie_id = s.movie_id
