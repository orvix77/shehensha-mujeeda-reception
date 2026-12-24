-- Run this once in Supabase SQL Editor for the Shehensha & Mujeeda invitation.
-- Dedicated table names keep this couple's responses separate from the other invitation.

create table if not exists public.shehensha_guest_wishes (
  id uuid primary key default gen_random_uuid(),
  guest_name text not null check (char_length(btrim(guest_name)) between 1 and 60),
  message text not null check (char_length(btrim(message)) between 1 and 500),
  created_at timestamptz not null default now()
);

create table if not exists public.shehensha_guest_rsvps (
  id uuid primary key default gen_random_uuid(),
  guest_name text not null check (char_length(btrim(guest_name)) between 1 and 60),
  response text not null check (response in ('attending', 'not_attending')),
  attendee_count integer not null default 1,
  created_at timestamptz not null default now(),
  constraint shehensha_attendee_count_valid check (
    (response = 'attending' and attendee_count between 1 and 20)
    or (response = 'not_attending' and attendee_count = 1)
  )
);

alter table public.shehensha_guest_wishes enable row level security;
alter table public.shehensha_guest_rsvps enable row level security;

-- Public guests may submit and read wishes.
grant select, insert on public.shehensha_guest_wishes to anon, authenticated;
drop policy if exists "Anyone can read Shehensha guest wishes" on public.shehensha_guest_wishes;
create policy "Anyone can read Shehensha guest wishes"
  on public.shehensha_guest_wishes
  for select
  to anon, authenticated
  using (true);
drop policy if exists "Anyone can submit Shehensha guest wishes" on public.shehensha_guest_wishes;
create policy "Anyone can submit Shehensha guest wishes"
  on public.shehensha_guest_wishes
  for insert
  to anon, authenticated
  with check (
    char_length(btrim(guest_name)) between 1 and 60
    and char_length(btrim(message)) between 1 and 500
  );

-- Signed-in admins may remove inappropriate wishes from a future admin dashboard.
grant delete on public.shehensha_guest_wishes to authenticated;
drop policy if exists "Authenticated admins can delete Shehensha guest wishes" on public.shehensha_guest_wishes;
create policy "Authenticated admins can delete Shehensha guest wishes"
  on public.shehensha_guest_wishes
  for delete
  to authenticated
  using (true);

-- Public guests may submit an RSVP. Only signed-in users can read or delete RSVP records.
grant insert on public.shehensha_guest_rsvps to anon, authenticated;
grant select, delete on public.shehensha_guest_rsvps to authenticated;
drop policy if exists "Anyone can submit Shehensha RSVPs" on public.shehensha_guest_rsvps;
create policy "Anyone can submit Shehensha RSVPs"
  on public.shehensha_guest_rsvps
  for insert
  to anon, authenticated
  with check (
    char_length(btrim(guest_name)) between 1 and 60
    and response in ('attending', 'not_attending')
    and (
      (response = 'attending' and attendee_count between 1 and 20)
      or (response = 'not_attending' and attendee_count = 1)
    )
  );
drop policy if exists "Authenticated admins can view Shehensha RSVPs" on public.shehensha_guest_rsvps;
create policy "Authenticated admins can view Shehensha RSVPs"
  on public.shehensha_guest_rsvps
  for select
  to authenticated
  using (true);
drop policy if exists "Authenticated admins can delete Shehensha RSVPs" on public.shehensha_guest_rsvps;
create policy "Authenticated admins can delete Shehensha RSVPs"
  on public.shehensha_guest_rsvps
  for delete
  to authenticated
  using (true);

-- Admin dashboard: allow the trusted authenticated admin to edit RSVP entries.
grant update on public.shehensha_guest_rsvps to authenticated;
drop policy if exists "Authenticated admins can update Shehensha RSVPs" on public.shehensha_guest_rsvps;
create policy "Authenticated admins can update Shehensha RSVPs"
  on public.shehensha_guest_rsvps
  for update
  to authenticated
  using (true)
  with check (
    char_length(btrim(guest_name)) between 1 and 60
    and response in ('attending', 'not_attending')
    and (
      (response = 'attending' and attendee_count between 1 and 20)
      or (response = 'not_attending' and attendee_count = 1)
    )
  );
