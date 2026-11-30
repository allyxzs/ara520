CREATE EXTENSION IF NOT EXISTS pgcrypto;

CREATE TABLE IF NOT EXISTS google_credentials (
  user_id TEXT PRIMARY KEY,
  refresh_token TEXT NOT NULL,
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS email_cache (
  id TEXT PRIMARY KEY,
  user_id TEXT NOT NULL,
  from_email TEXT NOT NULL,
  subject TEXT NOT NULL DEFAULT '',
  snippet TEXT NOT NULL DEFAULT '',
  category TEXT NOT NULL CHECK (category IN ('urgent','reply','billing','newsletter','spam')),
  summary TEXT NOT NULL DEFAULT '',
  received_at TIMESTAMPTZ,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX IF NOT EXISTS email_cache_user_created_idx ON email_cache(user_id, created_at DESC);

CREATE TABLE IF NOT EXISTS decisions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id TEXT NOT NULL,
  email_id TEXT NOT NULL,
  decision TEXT NOT NULL CHECK (decision IN ('send_as_is','edit_and_send','ignore','archive','snooze')),
  reply_text TEXT,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX IF NOT EXISTS decisions_user_created_idx ON decisions(user_id, created_at DESC);
