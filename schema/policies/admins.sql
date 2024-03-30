-- 

create policy "admin manages profiles" on profiles 
for all
using is_admin();

create policy "admin manages teams" on teams
for all
using is_admin();

create policy "admin manages coaches" on coaches
for all
using is_admin();

create policy "admin manages athletes" on athletes
for all
using is_admin();
