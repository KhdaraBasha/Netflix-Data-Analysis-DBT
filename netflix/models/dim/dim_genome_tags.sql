
--  **************************************
--  DIM GENOME TAGS TABLE
--  **************************************
WITH src_genome_tags AS (
    SELECT * FROM {{ ref('src_genome_tags') }}
)
SELECT
    tag_id,
    INITCAP(TRIM(tag)) AS tag_name,
    CURRENT_TIMESTAMP() AS data_load_date
FROM
    src_genome_tags