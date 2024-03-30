-- admins

create table if not exists admins (
    "profile_id" uuid references "profiles"     
        on delete cascade
        on update cascade,
    primary key("profile_id")
);

-- teams

create table if not exists teams (
    "id" uuid default public.uuid_generate_v4(),
    "name" text,
    "info" text,
    "active" boolean default true,
    "updated_at" timestamp with time zone,

    primary key (id)
);

-- coaches

create table if not exists coaches (
    "id" uuid default public.uuid_generate_v4(),
    "team_id" uuid not null references teams
        on delete cascade
        on update cascade,
    "profile_id" uuid null references profiles
        on delete set null 
        on update cascade,
    "active" boolean,
    "info" text,
    
    primary key (id)
);

-- athletes

create table if not exists athletes (
    "id" uuid default public.uuid_generate_v4(),
    "team_id" uuid not null references teams
        on delete cascade
        on update cascade,
    "profile_id" uuid null references profiles
        on delete set null 
        on update cascade,
    "parent_id" uuid null references profiles
        on delete set null
        on update cascade,
    "active" boolean,
    "info" text,
    
    primary key (id)
);

-- role key tables

create table if not exists coach_keys (
    "key" text default generate_uid(10),
    "coach_id" uuid references coaches,
    "created_at" timestamp with time zone default now(),
    
    primary key (key)
);


create table if not exists athlete_keys (
    "key" text default generate_uid(10),
    "athlete_id" uuid references athletes,
    --"created_at" timestamp not null default timezone('utc', now()),
    "created_at" timestamp with time zone default now(),
    
    primary key (key)
);

create table if not exists parent_keys (
    "key" text default generate_uid(10),
    "athlete_id" uuid references athletes,
    --"created_at" timestamp with timezone not null default timezone('utc', now()),
    "created_at" timestamp with time zone default now(),
    
    primary key (key)
);
