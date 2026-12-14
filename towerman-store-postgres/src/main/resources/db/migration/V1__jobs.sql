
create table jobs (
    id          uuid            primary key,
    name        text            not null unique,
    payload     jsonb           not null default '{}' :: jsonb,
    interval_ms bigint          not null check (interval_ms > 0),
    state       text            not null check (state in ('READY', 'RUNNING', 'SUCCEEDED', 'FAILED')),
    next_run_at timestamptz     not null,
    attempt     int             not null default 0,
    created_at  timestamptz     not null default now(),
    updated_at  timestamptz     not null default now()
);

create index job_due_idx on jobs (next_run_at) where state = 'READY';

create table job_runs (
    id      bigserial   primary key,
    job_id  uuid        not null references jobs (id) on delete cascade,
    attempt int         not null,
    worker_id   text    not null,
    started_at  timestamptz not null default now(),
    finished_at timestamptz,
    outcome text    check (outcome in  ('SUCCESS', 'FAILURE')),
    error   text
);

create index jobs_run_job_idx on job_runs (job_id, started_at desc);