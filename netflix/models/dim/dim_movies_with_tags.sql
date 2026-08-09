--  **************************************
--  DIM MOVIES WITH TAGS TABLE
--  **************************************

{{
    config(
        materialized = 'ephemeral'
    )
}}
WITH movies AS 
    (
        SELECT * FROM {{ ref('dim_movies') }}
    ),
    tags AS
    (
        SELECT * FROM {{ ref('dim_genome_tags') }}
    ),
    scores AS
    (
        SELECT * FROM {{ ref('fact_genome_scores') }}
    )
    SELECT 
        m.movie_id,
        m.movie_title,
        m.genres,
        t.tag_name,
        s.relevance_score,
        CURRENT_TIMESTAMP() AS data_load_date
    FROM
        movies AS M
    LEFT JOIN scores AS S ON s.movie_id = m.movie_id
    LEFT JOIn tags AS t on t.tag_id = s.tag_id
