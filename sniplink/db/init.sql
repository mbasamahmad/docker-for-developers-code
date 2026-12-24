-- Runs once, the first time the PostgreSQL container starts with an empty volume.
CREATE TABLE IF NOT EXISTS links (
    code       VARCHAR(9)  PRIMARY KEY,
    url        TEXT        NOT NULL,
    clicks     BIGINT      NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS links_url_idx ON links (url);
