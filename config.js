// Public, read-only settings for the cloud dashboard. The anon (publishable) key can only
// SELECT inspections (row-level security in schema.sql); the station's secret key never comes here.
window.PCB_CLOUD = {
  url: "https://gjsanncdmfyllvwjcapd.supabase.co",
  anonKey: "sb_publishable_qiy9Uujl67JGJUIjIVteQw_jbfnoKH5",
  table: "inspections",
  bucket: "inspections",
};
