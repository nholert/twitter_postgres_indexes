SELECT
    '#' || (h->>'text') AS tag,
    count(DISTINCT data->>'id') AS count
FROM tweets_jsonb
CROSS JOIN LATERAL jsonb_array_elements(
    COALESCE(
        data->'extended_tweet'->'entities'->'hashtags',
        data->'entities'->'hashtags',
        '[]'::jsonb
    )
) AS h
WHERE COALESCE(
    data->'extended_tweet'->'entities'->'hashtags',
    data->'entities'->'hashtags',
    '[]'::jsonb
) @> '[{"text":"coronavirus"}]'::jsonb
GROUP BY tag
ORDER BY count DESC, tag
LIMIT 1000;
