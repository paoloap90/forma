-- Punti Cardinali For Work — schema Supabase
-- Esegui questo script una volta sola, dal SQL Editor del progetto Supabase.

create table if not exists public.eventi (
  id uuid primary key default gen_random_uuid(),
  titolo text not null,
  tipo text not null check (tipo in ('desk','lab','jobday','donna','attrattiva')),
  comune text not null,
  data date not null,
  fascia text not null check (fascia in ('mattina','pomeriggio','giornata')),
  ora text not null,
  telefono text,
  luogo text not null,
  partner text,
  descrizione text,
  note text,
  immagine text,
  created_by uuid references auth.users(id) default auth.uid(),
  created_at timestamptz not null default now()
);

alter table public.eventi enable row level security;

-- Lettura: pubblica, chiunque visiti il sito deve poter vedere gli eventi.
create policy "eventi leggibili da tutti"
  on public.eventi for select
  to anon, authenticated
  using (true);

-- Scrittura (inserimento/rimozione): solo operatori con account (autenticati).
-- Come nel vecchio PIN condiviso, ogni operatore autenticato può gestire
-- tutti gli eventi, non solo i propri: è un pannello condiviso di rete.
create policy "eventi inseribili dagli operatori autenticati"
  on public.eventi for insert
  to authenticated
  with check (true);

create policy "eventi eliminabili dagli operatori autenticati"
  on public.eventi for delete
  to authenticated
  using (true);
