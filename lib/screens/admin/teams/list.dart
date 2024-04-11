import 'package:flutter/material.dart';

import 'package:acmemvp/components/acme_state.dart';
import 'package:acmemvp/utils/constants.dart';
import 'package:acmemvp/utils/forms.dart' as frm;
import 'package:acmemvp/utils/acmelist.dart';


import './main.dart' show AdminEditTeamScreen, AdminAddTeamScreen;

class AdminTeamsScreen extends StatefulWidget {

    static const route = '/admin/team/teams';
    static const title = 'Admin Teams';
    static const specs = <String, dynamic>{
        'fields': {'name': 'Name'},
    };

    const AdminTeamsScreen({Key? key}): super(key:key);

    @override
    AdminTeamsScreenState createState() => AdminTeamsScreenState();
}

class AdminTeamsScreenState extends AuthRequiredState<AdminTeamsScreen> {

    late String clubId;
    var _loading = true;
    var teams = <Map>[]; 
    //MapEntry<int, Map>? _removedRow;

    @override
    void didChangeDependencies(){
        super.didChangeDependencies();
        if (!_loading){
            return;
        }
        _loading = false;
        final args = getArgs();
        clubId = args['clubId']!;
        getTeams();
    }

    @override
    Widget build(BuildContext context) {
        return Scaffold(
            appBar: AppBar(title:const Text(AdminTeamsScreen.title)),
            body: Column(children: <Widget>[
                Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                        frm.Btn("Refresh", onPressed: ()=>getTeams()),
                        frm.Btn("Add team", onPressed: ()=>goToNewTeam()),
                    ],
                ),
                AcmeTeamList(
                    data: teams,
                    navAction: (teamId){
                        Navigator.of(context).pushNamed(
                            AdminEditTeamScreen.route, 
                            arguments:{"id": teamId}
                        );
                    }
                )
                //AcmeTable(
                //    specs:AdminTeamsScreen.specs,
                //    data:teams,
                //    actions: <AcmeRowAction>[
                //        AcmeRowAction(
                //            label: 'Edit',
                //            icon: const Icon(Icons.edit), 
                //            action: (data, index) async {
                //                Navigator.of(context).pushNamed(
                //                    AdminEditTeamScreen.route,
                //                    arguments:{"id": data['id']},
                //                );
                //            }
                //        ),
                //        AcmeRowAction(
                //            label: 'Delete', 
                //            icon: const Icon(Icons.delete), 
                //            action: (data, index) async {
                //                return await deleteTeam(data['id']);
                //            }
                //        ),
                //    ],
                //),
            ],)
        );
    }

    void goToNewTeam() {
        Navigator.of(context).pushNamed(
            AdminAddTeamScreen.route, 
            arguments:{"clubId": clubId}
        );
    }

    Future<void> getTeams() async{
        final resp = await supabase
            .rpc('get_club_teams', params:{'club_id': clubId})
            .execute();
        if (resp.error != null) {
            return;
        }
        setState((){
            teams = resp.data ?? teams;
        });
    }

    void updateTeam(String id) async{
        final resp = await supabase
            .from('teams')
            .update({'name': 'bar33'})
            .match({'id': id})
            .execute();
        if (resp.error != null) {
            print(resp.error); 
            return;
        }
        print(resp.data);
    }

    Future<bool> deleteTeam(String id) async{
        return supabase
            .from('teams')
            .delete()
            .match({'id': id})
            .execute()
        .then((resp){
            if (resp.error != null) {
                return false;
            } 
            return true;
        });
    } 
}
