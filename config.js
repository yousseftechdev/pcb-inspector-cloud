// Public, read-only settings for the cloud dashboard. The anon (publishable) key can only
// SELECT inspections (row-level security in schema.sql); the station's secret key never comes here.
window.PCB_CLOUD = {
  url: "https://YOUR-PROJECT.supabase.co",
  anonKey: "YOUR-ANON-KEY",
  table: "inspections",
  bucket: "inspections",
};
