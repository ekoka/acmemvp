drop type if exists activation_rv cascade;
create type activation_rv as (
    role text, 
    role_id uuid, 
    club_id uuid, 
    club text
);

drop function if exists activate;
create or replace function activate(
    key text, 
    -- returns
    out rv activation_rv
) as $$
declare
    profile_id uuid = auth.uid();
begin
    select * into rv from activate_coach(profile_id, key);
    if rv is not null then
        return;
    end if;
end;
$$ language plpgsql;

drop function if exists activate_role;
create or replace function activate_role(
    profile_id uuid, 
    key text,
    -- returns
    out rv activation_rv 
) as $$
declare
    table_name text;
    qry text;
    role_count int = 0;
begin
    -- get role from key
    update role_activation_keys
        set (role_count) = (role_count - 1)
        where key = activate_role.key
            and role_count > 0
        returning role, role_id
        into rv.role, rv.role_id;
    -- not found
    if rv.role_id is null then
        return;
    end if;
    --
    if rv.role = 'coach' then
        return profile_connect_coach(profile_id, role_id);
    end if;
    -- if rv.role = 'athlete':
    return profile_connect_athlete(profile_id, role_id);
end;
$$ language plpgsql;


drop function if exists profile_connect_coach;
create or replace function profile_connect_coach(
    profile_id uuid, 
    role_id uuid, 
    -- returns
    out rv activation_rv
) as $$
begin
    rv.role_id = role_id;
    rv.role = 'coach';
    --
    WITH connect_coach AS (
        update coaches
            set (profile_id, active) = (profile_connect_coach.profile_id, true)
            where id =  rv.role_id
                and profile_id is null
                and active is false
            returning club_id 
    )
    select name
        into rv.club
        from clubs c, update_coaches uc
        where c.id = uc.club_id;
        into rv.club_id;
    --
end;
$$ language plpgsql;

drop function if exists profile_connect_athlete;
create or replace function profile_connect_athlete(
    profile_id uuid, 
    role_id uuid, 
    -- returns
    out rv activation_rv
) as $$
begin
    rv.role_id = role_id;
    rv.role = 'athlete';
    --
    update athletes
        set (active) = (true)
        where id =  rv.role_id
        returning club_id 
        into rv.club_id;
    insert into athletes_profiles
        (athlete_id, profile_id)
        values (rv.role_id, profile_connect_athlete.profile_id);
    --
    select name
        into rv.club
        from clubs
        where id = rv.club_id;
end;
$$ language plpgsql;
