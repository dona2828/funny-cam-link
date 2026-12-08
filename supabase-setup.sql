-- TikTok Video: setup për galerinë private.
-- Ekzekutoje në Supabase Dashboard > SQL Editor.
-- Politikat e mëposhtme lejojnë vetëm INSERT anonim në folderin e administratorit;
-- leximin dhe fshirjen e lejojnë vetëm administratorit të autentikuar.

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values (
  'private-selfies',
  'private-selfies',
  false,
  5242880,
  array['image/jpeg']
)
on conflict (id) do update
set
  public = false,
  file_size_limit = 5242880,
  allowed_mime_types = array['image/jpeg'];

drop policy if exists "Visitors can upload consented selfies to owner folder" on storage.objects;
create policy "Visitors can upload consented selfies to owner folder"
on storage.objects
for insert
to anon
with check (
  bucket_id = 'private-selfies'
  and (storage.foldername(name))[1] = '5c015093-54ad-4352-b5df-940e51b8a81f'
);

drop policy if exists "Gallery owner can list and view own selfies" on storage.objects;
create policy "Gallery owner can list and view own selfies"
on storage.objects
for select
to authenticated
using (
  bucket_id = 'private-selfies'
  and (storage.foldername(name))[1] = auth.uid()::text
);

drop policy if exists "Gallery owner can delete own selfies" on storage.objects;
create policy "Gallery owner can delete own selfies"
on storage.objects
for delete
to authenticated
using (
  bucket_id = 'private-selfies'
  and (storage.foldername(name))[1] = auth.uid()::text
);
