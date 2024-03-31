-- profiles
create table if not exists profiles (
  "id" uuid references auth.users not null,
  "created_at" timestamp with time zone,
  "updated_at" timestamp with time zone,
  --"username" text unique,
  "name" text null,
  "avatar_url" text,

  primary key (id)
  --unique(username),
  --constraint username_length check (char_length(username) >= 3)
);

-- admins

create table if not exists admins (
    "profile_id" uuid references "profiles"     
        on update cascade
        on delete cascade,
    primary key("profile_id")
);

-- clubs 

create table if not exists clubs (
    "id" uuid default uuid_generate_v4(),
    "name" text,
    "info" text,
    "active" boolean default true,
    "created_at" timestamp with time zone,
    "updated_at" timestamp with time zone,

    primary key (id)
);

-- teams

create table if not exists teams (
    "id" uuid default uuid_generate_v4(),
    "club_id" uuid not null references clubs 
        on update cascade
        on delete restrict,
    "name" text,
    "info" text,
    "active" boolean default true,
    "created_at" timestamp with time zone,
    "updated_at" timestamp with time zone,

    primary key (id)
);

-- coaches

create table if not exists coaches (
    "id" uuid default uuid_generate_v4(),
    "club_id" uuid not null references clubs
        on update cascade
        on delete restrict,
    "profile_id" uuid null references profiles
        on delete set null 
        on update cascade,
    "active" boolean,
    "info" text,
    
    primary key (id)
);

-- athletes

create table if not exists athletes (
    "id" uuid default uuid_generate_v4(),
    "club_id" uuid not null references clubs
        on update cascade
        on delete restrict, 
    "active" boolean,
    "info" text,
    
    primary key (id)
);

create table if not exists athletes_profiles (
    "athlete_id" uuid not null references athletes
        on update cascade
        on delete cascade,
    "profile_id" uuid null references profiles 
        on update cascade
        on delete cascade, 
    primary key (athlete_id, profile_id)
);

-- teams_athletes associations

create table if not exists teams_athletes (
    "team_id" uuid not null references teams
        on update cascade
        on delete cascade,
    "athlete_id" uuid null references athletes
        on update cascade
        on delete cascade, 
    
    primary key (team_id, athlete_id)

    -- TODO: add a constraint that athletes.club_id = teams.club_id
);


-- teams_coaches associations

create table if not exists teams_coaches (
    "team_id" uuid not null references teams
        on update cascade
        on delete cascade,
    "coach_id" uuid null references coaches
        on update cascade
        on delete cascade, 
    
    primary key (team_id, coach_id)
    
    -- TODO: add a constraint that coach.club_id = teams.club_id
);

-- role key tables

create table if not exists coach_keys (
    "key" text default generate_uid(10),
    "coach_id" uuid references coaches 
        on update cascade
        on delete cascade,
    "created_at" timestamp with time zone default now(),
    
    primary key (key)
);


create table if not exists athlete_keys (
    "key" text default generate_uid(10),
    "athlete_id" uuid references athletes
        on update cascade
        on delete cascade,
    --"created_at" timestamp not null default timezone('utc', now()),
    "created_at" timestamp with time zone default now(),
    
    primary key (key)
);

create table if not exists parent_keys (
    "key" text default generate_uid(10),
    "athlete_id" uuid references athletes
        on update cascade
        on delete cascade,
    --"created_at" timestamp with timezone not null default timezone('utc', now()),
    "created_at" timestamp with time zone default now(),
    
    primary key (key)
);
