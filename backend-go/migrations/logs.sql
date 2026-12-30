DROP TABLE IF EXISTS
    public.cache,
    public.cache_locks,
    public.error_logs,
    public.failed_jobs,
    public.job_batches,
    public.jobs,
    public.password_reset_tokens,
    public.personal_access_tokens,
    public.voices,
    public.vote_options,
    public.votes,
    public.sessions,
    public.visits;

CREATE TABLE IF NOT EXISTS public.logs (
    id BIGSERIAL PRIMARY KEY,
    time TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    duration INTEGER NOT NULL,
    user_agent TEXT,
    url VARCHAR(256),
    ip VARCHAR(45)
);