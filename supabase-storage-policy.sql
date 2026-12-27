insert into storage.buckets (id, name, public)
values ('private-cv', 'private-cv', false)
on conflict (id) do update set public = false;

drop policy if exists "Authenticated users can read private CV" on storage.objects;

create policy "Authenticated users can read private CV"
on storage.objects
for select
to authenticated
using (bucket_id = 'private-cv');
