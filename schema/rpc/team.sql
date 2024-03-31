drop type if exists team_connection_rv cascade;
create type team_conncection_rv as (
    team_id uuid, 
    team text,
    role_id uuid, 
    role text
);

drop function if exists connect_team_athlete;
create or replace function connect_team_athlete(
    team_id uuid, 
    athlete_id uuid, 
    out rv team_connection_rv
)
as $$
begin
    insert into teams_athletes
        (team_id, athlete_id)
        values (team_id, athlete_id);
    select name
        into rv.team
        from teams
        where id = team_id;
    rv.role = 'athlete';
    rv.role_id = athlete_id;
    rv.team_id = team_id;
end;
$$ language plgsql;

drop function if exists connect_team_coach;
create or replace function connect_team_coach(
    team_id uuid, 
    coach_id uuid, 
    out rv team_connection_rv
)
as $$
begin
    insert into teams_coaches
        (team_id, coach_id)
        values (team_id, coach_id);
    select name
        into rv.team
        from teams
        where id = team_id;
    rv.role = 'coach';
    rv.role_id = coach_id;
    rv.team_id = team_id;
end;
$$ language plgsql;
