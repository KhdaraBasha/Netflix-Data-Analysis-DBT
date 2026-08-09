
--  *********************
--  RAW MOVIES TABLE
--  *********************
WITH raw_movies AS (
    SELECT
        *,
        CURRENT_DATE AS data_load_date
    FROM MOVIELENS.RAW.RAW_MOVIES
)
SELECT
    movieId as movie_id,
    title as title,
    genres as genres,
    data_load_date
FROM
    raw_movies