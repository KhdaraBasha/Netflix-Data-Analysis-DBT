
--  *************************************
--  RAW LINKS TABLE
--  *************************************
WITH raw_links AS 
    (
    SELECT * 
    FROM MOVIELENS.RAW.RAW_LINKS
    )
    SELECT
        movieId AS movie_id,
        imdbId AS imdb_id,
        tmdbId as tmb_id
    FROM
        raw_links
