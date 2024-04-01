import 'package:flutter/widgets.dart';
import 'package:http/http.dart' as http;
import 'package:acmemvp/utils/http.dart' as localhttp;
import 'dart:convert';
    
import 'package:acmemvp/models/main.dart' show Auth, User;
import '../services.dart' show APIKeys;
import './athletes.dart' as aths; 
import './coaches.dart' as cchs; 


class Team {
    String? teamId;
    String? name;
    String? activity_type;

    Team({this.teamId, this.name, this.activity_type});
    
    Team.fromMap(Map<String, dynamic> data) {
        teamId = data['teamId']; 
        name = data['name']; 
        activity_type = data['activity_type'];
    }

    String get toJson {
        return json.encode({
            'name': name,
            'activity_type': activity_type,
        });
    }
}

class Teams with ChangeNotifier {
    
    static final teamsUrl = 'https://acme-mvp-default-rtdb.firebaseio.com/acmemvp/teams';
    static final teamKeysUrl = 'https://acme-mvp-default-rtdb.firebaseio.com/acmemvp/team_keys.json';
    Auth? _auth;
    List<Team> items = []; 

    Teams([this._auth]);

    Teams.fromObj(Teams obj, [this._auth]){
        items = obj.items;
    }

    Auth? get auth {
        return _auth;
    }

    set auth(Auth? value) {
        _auth = value;
    }

    Future<Team?> getTeam(String? teamId) async {
        final token = auth?.token;
        if (teamId==null || token==null) {
            return null;
        }

        final url = Teams.teamUri(teamId, token);
        final resp = await http.get(url);
        final data = json.decode(resp.body);
        if (data['error'] != null) {
            // TODO e.g. HTTP & API errors
            // TODO: throw a custom Http Error here
            return null;
        }
        data['teamId'] = teamId;
        return Team.fromMap(data);
    }

    static Uri teamUri(String teamId, String? token){
        return Uri.parse('$teamsUrl/$teamId.json').replace(queryParameters:{"auth": token});
    }

    Future<void> saveTeam(Team team) async{
        Teams.save(team, auth).then((_) => notifyListeners());
    }

    static Future<void> save(Team? team, Auth? auth) async {
        if (team == null || auth==null){
            return;
        }
        try{
            if (team.teamId==null) {
                final uri = Uri.parse("${teamsUrl}.json").replace(queryParameters:{"auth": auth.token});
                final resp = await localhttp.post(uri, body:team.toJson);
                team.teamId = resp.data?['name'];
                await cchs.generateCoaches(team.teamId, 20);
                await aths.generateAthletes(team.teamId, 2);
            } else {
                final resp = await localhttp.patch(Teams.teamUri(team.teamId!, auth.token), body:team.toJson);
            }
        } catch(err) {
            print(err);
        }
    }

    Future<List<Team>> getAll() async{
        final url = Uri.parse("${teamsUrl}.json").replace(
            queryParameters:{"auth": auth?.token}
        );
        try {
            final resp = await http.get(url);
            final data = json.decode(resp.body);
            final rv = <Team>[];
            data.entries.forEach((e){
                final t = Team.fromMap(e.value);
                t.teamId = e.key;
                rv.add(t);
            });
            return rv;
        } catch (err) {
            print(err);
        }
        return [];
    }

    Future<void> addCoach(User? coach, String? teamCode) async{
        if (coach == null || teamCode == null) {
            return;
        }
        var url = Uri.parse('${teamsUrl}.json').replace(
            queryParameters: {
                "auth": auth?.token, 
                "orderBy": '"teamCode"',
                "equalTo": '"${teamCode}"',
            },
        );
        
        var resp = await http.get(url);
        
        var team = json.decode(resp.body);
        if (team == null) {
            return;
        }
        final e = team.entries.first;
        // --
        final coachTeamsUrl = 'https://acme-mvp-default-rtdb.firebaseio.com/acmemvp/coach-teams/${coach.userId}/${e.key}.json';
        
        url = Uri.parse(coachTeamsUrl).replace(queryParameters:{"auth": auth?.token});
        await http.patch(url, body: json.encode({
            "teamId": e.key,
            "name": e.value['name'],
        }));
    }

    Future<List<Team>> loadCoachTeams(User? coach) async{
        if (coach==null){
            return [];
        }
        final coachTeamsUrl = 'https://acme-mvp-default-rtdb.firebaseio.com/acmemvp/coach-teams/${coach.userId}';
        final url = Uri.parse("${coachTeamsUrl}.json").replace(
            queryParameters:{"auth": auth?.token}
        );
        //try {
            print(url);
            final resp = await http.get(url);
            final data = json.decode(resp.body);
            print(data);
            final rv = <Team>[];
            data.entries.forEach((e){
                final t = Team.fromMap(e.value);
                t.teamId = e.key;
                rv.add(t);
            });
            return rv;
        //} catch(err) {
        //    print('load teams error');
        //    print(err);
        //}
        return [];
    }
}
