
--  **************************************
--  DIM GENOME SCORES TABLE
--  **************************************
WITH src_genome_scores AS (
    SELECT * FROM {{ (ref('src_genome_score')) }}
)
SELECT
    movie_id,
    tag_id,
    ROUND(relevance, 4) AS relevance_score,
    CURRENT_TIMESTAMP() AS data_load_date
FROM
    src_genome_scores
WHERE
    relevance > 0
