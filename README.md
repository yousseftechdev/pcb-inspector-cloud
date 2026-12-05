# AI PCB Inspector: cloud dashboard

Read-only dashboard for the Grade 12 Capstone PCB inspection station (Group 14332).
The Raspberry Pi station uploads every inspection (verdict, score, timings, photo, annotated
result, anomaly map) to Supabase; this page reads them with the public read-only key.

- `index.html`: the dashboard (filters, KPIs, charts, per-board table, image viewer, CSV export, live updates)
- `config.js`: Supabase project URL and publishable (anon) key
- `schema.sql`: table, read-only policy, storage bucket
