-- from Admin
create_key_athlete(athlete_id);
create_key_coach(coach_id);

-- from Profile
activate_key(key);

connect_team_athlete(team_id, athlete_id)
connect_team_coach(team_id, coach_id)

-- from Athlete
athlete_view_teams()

-- from Coach
coach_view_teams()

-- from Team
team_view_roster()
team_view_athlete()
team_view_coach()


