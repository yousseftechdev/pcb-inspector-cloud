-- AI PCB Inspector: cloud store (Supabase). Run once in the SQL editor or with `supabase db query`.
-- The station writes with the secret (service role) key held only on the Pi.
-- The public dashboard reads with the publishable (anon) key: SELECT only.

create table if not exists public.inspections (
  id                    text primary key,          -- station id: YYYYMMDD_HHMMSS_mmm
  station               text not null default 'ypi',
  time                  timestamptz not null,      -- verdict time on the station clock
  trigger               text,                      -- ir | button | timer | upload
  board                 text not null,
  model                 text,
  input_hw              text,
  verdict               text not null check (verdict in ('PASS', 'FAIL')),
  score_norm            real,
  score                 real,
  threshold             real,
  regions               jsonb default '[]'::jsonb,
  capture_ms            real,
  preprocess_ms         real,
  inference_ms          real,
  post_ms               real,
  decision_ms           real,
  trigger_to_verdict_ms real,
  annotate_ms           real,
  cpu_temp_c            real,
  arm_mhz               real,
  throttled             text,
  truth                 text check (truth in ('good', 'defect')),
  located               text check (located in ('yes', 'no')),
  notes                 text,
  photo_path            text,
  result_path           text,
  map_path              text,
  queued_at             timestamptz,               -- when the station queued the upload
  received_at           timestamptz not null default now()  -- when the cloud stored it
);

create index if not exists inspections_time_idx on public.inspections (time desc);
create index if not exists inspections_board_idx on public.inspections (board, verdict);

alter table public.inspections enable row level security;
drop policy if exists "public read" on public.inspections;
create policy "public read" on public.inspections for select to anon, authenticated using (true);

-- Live updates on the dashboard
do $$ begin
  alter publication supabase_realtime add table public.inspections;
exception when duplicate_object then null; end $$;

-- Images: public-read bucket, written only by the station
insert into storage.buckets (id, name, public)
values ('inspections', 'inspections', true)
on conflict (id) do update set public = true;
