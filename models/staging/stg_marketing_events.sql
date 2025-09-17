WITH source AS (
    SELECT
        *
    FROM
        {{ ref('raw_marketing_events') }}
),
renamed AS (
    SELECT
        event_date::date as event_date,
        event_name,
        description as event_description
    FROM
        source
)
SELECT
    *
FROM
    renamed