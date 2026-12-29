-- Catatan Tangkapan: jalankan sekali di Supabase > SQL Editor, di project BARU.
-- Jangan pakai project yang berisi data perusahaan, karena pendaftaran di aplikasi ini terbuka untuk umum.
--
-- Setelah ini, di Authentication > Sign In / Providers > Phone:
--   1. Nyalakan Phone. Supabase meminta data penyedia SMS; isi contoh saja, karena SMS tidak dikirim.
--   2. Matikan "Enable phone confirmations".
--   3. Atur panjang kata sandi minimal 8.
-- Lalu isi SUPA di index.html dengan Project URL dan publishable key (bukan secret key).

create table public.records (
  user_id    uuid not null default auth.uid() references auth.users (id) on delete cascade,
  id         text not null check (length(id) between 1 and 64),
  kind       text not null check (kind in ('settings','vessels','catches','notas','costs')),
  data       jsonb not null check (pg_column_size(data) < 8192),
  deleted    boolean not null default false,
  updated_at timestamptz not null default now(),
  primary key (user_id, id)
);
create index records_changes on public.records (user_id, updated_at, id);

create function public.touch_record() returns trigger language plpgsql set search_path = '' as
$$ begin new.updated_at := now(); return new; end $$;
create trigger touch before insert or update on public.records
  for each row execute function public.touch_record();

-- Setiap orang hanya bisa membaca dan mengubah catatannya sendiri.
alter table public.records enable row level security;
create policy "baca milik sendiri"  on public.records for select to authenticated using ((select auth.uid()) = user_id);
create policy "tambah milik sendiri" on public.records for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "ubah milik sendiri"  on public.records for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
revoke all on public.records from anon, authenticated;
grant select, insert, update on public.records to authenticated;

-- Lupa kata sandi: pastikan dulu orangnya benar (telepon nomornya), ganti dua nilai di bawah, lalu jalankan.
-- Minta orangnya langsung mengganti kata sandi di Pengaturan.
--   update auth.users set encrypted_password = extensions.crypt('SANDI-SEMENTARA', extensions.gen_salt('bf')) where phone = '6281234567890';
--   delete from auth.sessions where user_id = (select id from auth.users where phone = '6281234567890');
