
--  **************************************
--  DIM MOVIES TABLE
--  **************************************
WITH src_movies AS  (
    SELECT * FROM {{ ref('src_movies') }}
)
SELECT
    movie_id,
    INITCAP(TRIM(title)) AS movie_title,
    SPLIT(TRIM(genres), '|') as movie_generes_array,
    genres,
    CURRENT_TIMESTAMP() AS data_load_date
FROM
    src_movies