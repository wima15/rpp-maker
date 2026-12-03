-- Jalankan sekali di Supabase (SQL Editor) pada project tujuan (yang sama dengan atp_hasil). Aman dijalankan ulang.
-- Menyimpan hasil menu Buat KKTP (disusun dari ATP yang tersimpan di atp_hasil). Pemakaian AI tetap dicatat di tabel api_key_usage yang sudah ada (aksi 'KKTP').
create table if not exists public.kktp_hasil (
  id bigint generated always as identity primary key,
  created_at timestamptz not null default now(),
  updated_at timestamptz,
  nama_guru text not null default '',
  kepala_sekolah text not null default '',
  satuan_pendidikan text not null default '',
  mata_pelajaran text not null default '',
  fase text not null default '',
  semester text not null default '',
  tahun_ajaran text not null default '',
  model text not null default '',
  atp_id bigint,
  bentuk text not null default 'rubrik',   -- rubrik | interval | deskripsi
  batas_level text not null default '',    -- batas bawah level Cukup, Baik, Sangat Baik, mis. 56,75,90
  kktp_html text
);
create index if not exists kktp_hasil_guru_idx on public.kktp_hasil (nama_guru, created_at desc);

alter table public.kktp_hasil enable row level security;
drop policy if exists "kktp_hasil insert" on public.kktp_hasil;
drop policy if exists "kktp_hasil select" on public.kktp_hasil;
drop policy if exists "kktp_hasil update" on public.kktp_hasil;
drop policy if exists "kktp_hasil delete" on public.kktp_hasil;
create policy "kktp_hasil insert" on public.kktp_hasil for insert to anon, authenticated with check (true);
create policy "kktp_hasil select" on public.kktp_hasil for select to anon, authenticated using (true);
create policy "kktp_hasil update" on public.kktp_hasil for update to anon, authenticated using (true) with check (true);
create policy "kktp_hasil delete" on public.kktp_hasil for delete to anon, authenticated using (true);
