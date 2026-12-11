CREATE INDEX IF NOT EXISTS idx_jsonb_hashtags
ON tweets_jsonb USING GIN (
    (COALESCE(
        data->'extended_tweet'->'entities'->'hashtags',
        data->'entities'->'hashtags',
        '[]'::jsonb
    )) jsonb_path_ops
);

CREATE INDEX IF NOT EXISTS idx_jsonb_text
ON tweets_jsonb USING GIN (
    to_tsvector(
        'english',
        COALESCE(
            data->'extended_tweet'->>'full_text',
            data->>'text'
        )
    )
);
