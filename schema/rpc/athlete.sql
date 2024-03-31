drop function if exists athlete_view_teams;
create or replace function athlete_view_teams(
    athlete_id uuid, 
    out setof record 
) as $$
begin
end;
$$ language plpgsql;
