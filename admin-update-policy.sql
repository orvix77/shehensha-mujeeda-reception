
-- Optional admin editing of RSVP records (required by the dashboard's Edit action).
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
