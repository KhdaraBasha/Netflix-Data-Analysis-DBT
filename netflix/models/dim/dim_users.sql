
--  **************************************
--  DIM USERS TABLE
--  **************************************
WITH usres_ratings AS (
    SELECT DISTINCT USER_ID FROM {{ ref('src_ratings') }}
),
    users_tags AS (
    SELECT DISTINCT USER_ID FROM {{ ref('src_tags') }}
    )
SELECT *, CURRENT_TIMESTAMP() AS data_load_date FROM usres_ratings
UNION
SELECT *, CURRENT_TIMESTAMP() AS data_load_date FROM users_tags