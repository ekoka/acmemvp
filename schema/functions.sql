-- is admin

create or replace function is_admin() returns boolean as $$
declare
rv bool;
begin
    select count(*) > 0 into rv
    from admins a1
    where a1.profile_id = auth.uid();
    return rv;
end;
$$ language plpgsql security definer;  

-- key generator

create or replace function generate_uid(size int) returns text as $$
declare
    characters text = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    bytes bytea = gen_random_bytes(size);
    l int = length(characters);
    i int = 0;
    output text = '';
begin
    while i < size loop
        output = output || substr(characters, get_byte(bytes, i) % l + 1, 1);
        i = i + 1;
    end loop;
    return output;
end;
$$ language plpgsql volatile;

-- 

-- create coach key 
create or replace function create_coach_key(in_coach_id uuid) returns text as $$
declare
    out_key text;
begin
    insert into coach_keys ("coach_id") values (in_coach_id) returning key into out_key;
    return out_key;
end;
$$ language plpgsql volatile;

-- create athlete and parent keys 
create or replace function create_athlete_key(in_athlete_id uuid) returns text as $$
declare
    out_key text;
begin
    insert into athlete_keys ("athlete_id") values (in_athlete_id) returning key into out_key;
    return out_key;
end;
$$ language plpgsql volatile;

create or replace function create_parent_key(in_athlete_id uuid) returns text as $$
declare
    out_key text;
begin
    insert into parent_keys ("athlete_id") values (in_athlete_id) returning key into out_key;
    return out_key;
end;
$$ language plpgsql volatile;

-- connect profile to coach
create or replace function connect_coach(in_profile_id uuid, in_key text) returns boolean as $$
declare
    out_coach_id uuid;
    inserted boolean;
begin
    select coach_id 
        into out_coach_id
        from coach_keys 
        where "key" = in_key; 
    
    update coaches     
        set "profile_id" = in_profile_id 
        where "id" = out_coach_id 
            and "profile_id" is null 
            returning true into inserted; 
        
    if inserted then
        delete from coach_keys 
            where "key" = in_key; 
    end if;
    return inserted;
end;
$$ language plpgsql volatile;

-- connect profile to athlete as athlete
create or replace function connect_athlete(in_profile_id uuid, in_key text) returns boolean as $$
declare
    out_athlete_id uuid;
    inserted boolean;
begin
    select athlete_id 
        into out_athlete_id
        from athlete_keys 
        where "key" = in_key; 
    
    update athletes     
        set "profile_id" = in_profile_id 
        where "id" = out_athlete_id 
            and "profile_id" is null 
            returning true into inserted; 
        
    if inserted then
        delete from athlete_keys 
            where "key" = in_key; 
    end if;
    return inserted;
end;
$$ language plpgsql volatile;

-- connect profile to athlete as parent
create or replace function connect_parent(in_profile_id uuid, in_key text) returns boolean as $$
declare
    out_athlete_id uuid;
    inserted boolean;
begin
    select athlete_id 
        into out_athlete_id
        from parent_keys
        where "key" = in_key; 
    
    update athletes     
        set "parent_id" = in_profile_id 
        where "id" = out_athlete_id
            and "profile_id" is null 
            returning true into inserted; 
        
    if inserted then
        delete from parent_keys 
            where "key" = in_key;
    end if;
    return inserted;
end;
$$ language plpgsql volatile;
