create or replace function coach_views_athlete(_athlete_id uuid) returns boolean as $$
declare 
rv bool;
begin
    select count(*) > 0 into rv
    from coaches c1
    join teams_coaches tc1 
        on tc1.coach_id = c1.id
    join teams_atheletes ta1
        on tc1.team_id = ta1.team_id
    where 
        c1.profile_id = auth.uid()
        and ta1.athlete_id = _athlete_id;
    return rv;
end;
$$ language plpgsql security definer;  

create or replace function coach_manages_team(_team_id uuid) returns boolean as $$
declare 
rv bool;
begin
    select count(*) > 0 into rv
    from coaches c1
    join teams_coaches tc1 
        on tc1.coach_id = c1.id
    where 
        c1.profile_id = auth.uid()
        and tc1.team_id = _team_id;
    return rv;
end;
$$ language plpgsql security definer;  

--

create policy "Athletes can manage their own record" on atheletes
for all 
using ( auth.uid() = profile_id );

create policy "Coach can view Athletes in their team" on atheletes
for select
using ( coach_views_athlete(athlete_id) );

create policy "Coach can manage Team" on teams
for all
using ( coach_manages_team(id) );

