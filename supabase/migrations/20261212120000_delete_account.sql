-- Account verwijderen door de gebruiker zelf (AVG: recht op verwijdering).
-- Alle tabellen verwijzen met "on delete cascade" naar auth.users, dus met de gebruiker
-- verdwijnen ook profiel, cloud-synchronisatie en alle gamification-gegevens.
create or replace function public.delete_my_account()
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare uid uuid := auth.uid();
begin
  if uid is null then raise exception 'niet ingelogd'; end if;
  delete from auth.users where id = uid;
end $$;

revoke execute on function public.delete_my_account() from public, anon;
grant execute on function public.delete_my_account() to authenticated;
