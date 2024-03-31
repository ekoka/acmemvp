/* TODO: 
get_club_teams(club_id)
*/

create or replace function get_club_coaches(club_id uuid) 
returns table ( id uuid, profile_id uuid, name text, active bool) as $$
declare
    _in_club_id uuid = club_id;
begin
    for id, profile_id, name, active in 
        select c.id, c.profile_id, p.name, active 
        from coaches c
        left join profiles p 
            on c.profile_id = p.id
        where c.club_id = _in_club_id
    loop
        return next;
    end loop;
    return;
end;
$$ language plpgsql;  
