-- Pega esto en Supabase -> SQL Editor -> Run (una sola vez)

insert into storage.buckets (id, name, public)
values ('dibujos', 'dibujos', true)
on conflict (id) do nothing;

create policy "ver dibujos" on storage.objects
  for select using (bucket_id = 'dibujos');

create policy "subir dibujos" on storage.objects
  for insert to authenticated with check (bucket_id = 'dibujos');

create policy "borrar dibujos" on storage.objects
  for delete to authenticated using (bucket_id = 'dibujos');
