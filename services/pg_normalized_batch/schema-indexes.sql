CREATE INDEX IF NOT EXISTS idx_tags_tag_id
ON tweet_tags USING BTREE (tag, id_tweets);

CREATE INDEX IF NOT EXISTS idx_tags_id_tag
ON tweet_tags USING BTREE (id_tweets, tag);

CREATE INDEX IF NOT EXISTS idx_tweets_id_lang
ON tweets USING BTREE (id_tweets, lang);

CREATE INDEX IF NOT EXISTS idx_tweets_text
ON tweets USING GIN (to_tsvector('english', text));
