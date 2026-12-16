-- ============================================================================
-- Kunci akses tabel Supabase.
-- Jalankan di Supabase Dashboard -> SQL Editor.
--
-- KENAPA INI PERLU:
-- Key "sb_publishable_..." BUKAN rahasia. Key itu memang ikut terpasang di
-- aplikasi dan bisa diambil siapa pun dari APK. Yang membuat data aman adalah
-- Row Level Security (RLS). Selama RLS mati, siapa pun yang punya key bisa
-- SELECT / INSERT / UPDATE / DELETE ke semua tabel.
--
-- CARA PAKAI:
--   Opsi A (paling aman, aplikasi perlu login Supabase Auth dulu):
--     jalankan seluruh file ini.
--   Opsi B (sementara, aplikasi masih bisa membaca data):
--     jalankan seluruh file ini, lalu buka komentar bagian
--     "OPSI B: BACA-SAJA UNTUK ANON" di bawah.
--
-- Setelah RLS aktif, key publishable hanya bisa melakukan apa yang diizinkan
-- policy. Tanpa policy = ditolak (default deny).
-- ============================================================================

-- 1. Aktifkan RLS di semua tabel aplikasi.
alter table public.kamar      enable row level security;
alter table public.penghuni   enable row level security;
alter table public.pembayaran enable row level security;

-- 2. Hapus policy lama yang permisif (mis. "enable read/write for all").
do $$
declare
  p record;
begin
  for p in
    select policyname, tablename
    from pg_policies
    where schemaname = 'public'
      and tablename in ('kamar', 'penghuni', 'pembayaran')
  loop
    execute format('drop policy %I on public.%I', p.policyname, p.tablename);
  end loop;
end $$;

-- 3. Setelah ini default-nya TOLAK SEMUA untuk anon & authenticated.
--    Aplikasi tidak bisa baca/tulis sampai kamu menambah policy yang cocok
--    dengan cara login aplikasi.

-- ---------------------------------------------------------------------------
-- OPSI B: BACA-SAJA UNTUK ANON.
-- Buka komentar kalau aplikasi masih memakai publishable key tanpa login.
-- Insert/update/delete tetap ditolak, jadi orang luar tidak bisa menambah data.
--
-- PERINGATAN: ini masih membocorkan data pribadi (nama, no HP penghuni) ke
-- publik. Pakai hanya sebagai penahan sementara.
-- ---------------------------------------------------------------------------
-- create policy "anon baca kamar"      on public.kamar      for select to anon using (true);
-- create policy "anon baca penghuni"   on public.penghuni   for select to anon using (true);
-- create policy "anon baca pembayaran" on public.pembayaran for select to anon using (true);

-- ---------------------------------------------------------------------------
-- OPSI A lanjutan: setelah login memakai Supabase Auth (role authenticated),
-- buka komentar di bawah agar admin yang sudah login bisa baca/tulis.
-- ---------------------------------------------------------------------------
-- create policy "admin kelola kamar" on public.kamar for all to authenticated
--   using (true) with check (true);
-- create policy "admin kelola penghuni" on public.penghuni for all to authenticated
--   using (true) with check (true);
-- create policy "admin kelola pembayaran" on public.pembayaran for all to authenticated
--   using (true) with check (true);
