SELECT
    tag,
    count(DISTINCT data->>'id') AS count
FROM tweets_jsonb
CROSS JOIN LATERAL (
    SELECT '#' || (h->>'text') AS tag
    FROM jsonb_array_elements(
        COALESCE(
            data->'extended_tweet'->'entities'->'hashtags',
            data->'entities'->'hashtags',
            '[]'::jsonb
        )
    ) AS h

    UNION ALL

    SELECT '$' || (s->>'text') AS tag
    FROM jsonb_array_elements(
        COALESCE(
            data->'extended_tweet'->'entities'->'symbols',
            data->'entities'->'symbols',
            '[]'::jsonb
        )
    ) AS s
) AS tags
WHERE to_tsvector(
    'english',
    COALESCE(
        data->'extended_tweet'->>'full_text',
        data->>'text'
    )
) @@ to_tsquery('english', 'coronavirus')
AND data->>'lang' = 'en'
GROUP BY tag
ORDER BY count DESC, tag
LIMIT 1000;
