-- generate club coaches
create or replace function generate_coaches () returns trigger
as $fnc$
declare
    club_id uuid = new.id;
    cnt int = tg_argv[0];
begin
    loop 
        insert into coaches ("club_id") values (club_id);
        cnt = cnt - 1; 
        if cnt = 0 then
            exit;
        end if;
    end loop;
    return new;
end
$fnc$ language plpgsql;

drop trigger if exists generate_club_coaches on public.clubs cascade;
create trigger generate_club_coaches
    after insert on public.clubs
    for each row
        execute procedure
            public.generate_coaches(10);

-- generate club athletes
create or replace function generate_athletes () returns trigger
as $fnc$
declare
    club_id uuid = new.id;
    cnt int = tg_argv[0];
begin
    loop 
        insert into athletes ("club_id") values (club_id);
        cnt = cnt - 1; 
        if cnt = 0 then
            exit;
        end if;
    end loop;
    return new;
end
$fnc$ language plpgsql;

drop trigger if exists generate_club_athletes on public.clubs cascade;
create trigger generate_club_athletes
    after insert on public.clubs
    for each row
        execute procedure
            public.generate_athletes(40);
    
