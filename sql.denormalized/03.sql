SELECT
    data->>'lang' AS lang,
    count(DISTINCT data->>'id') AS count
FROM tweets_jsonb
WHERE COALESCE(
    data->'extended_tweet'->'entities'->'hashtags',
    data->'entities'->'hashtags',
    '[]'::jsonb
) @> '[{"text":"coronavirus"}]'::jsonb
GROUP BY lang
ORDER BY count DESC, lang;
