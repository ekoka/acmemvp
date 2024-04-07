import 'package:flutter/material.dart';
import 'package:collection/collection.dart'; // using mapIndexed
import 'dart:collection';
//import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:acmemvp/components/acme_state.dart';
import 'package:acmemvp/utils/constants.dart';
import 'package:acmemvp/utils/forms.dart' as frm;
import 'package:acmemvp/utils/builders/acmeform.dart';

import 'package:acmemvp/screens/admin/main.dart' show 
    AdminAthletesScreen, 
    AdminTeamsScreen,
    AdminCoachesScreen ;

class AdminEditClubScreen extends StatefulWidget {
    
    static const route = '/admin/clubs/edit';
    static const title = 'Admin Clubs - Edit';
    static const specs = {
        'inputs': {
            'name': {'label': 'Name', 'type': 'text'},
        }
    };
    
    const AdminEditClubScreen({Key? key}): super(key:key);
    
    @override
    AdminEditClubScreenState createState() => AdminEditClubScreenState();
}

final emptyData = AcmeForm.emptyData(AdminEditClubScreen.specs);

class AdminEditClubScreenState extends AuthRequiredState<AdminEditClubScreen> {
    
    late String id;
    var club = emptyData; 
    var _loading = true;

    @override
    void didChangeDependencies(){
        super.didChangeDependencies();
        if (!_loading){
            return;
        }
        final args = getArgs();
        id = args['id']!;
        _loading = false;
        getClub();
    }

    void goToCoaches() { 
        Navigator.of(context).pushNamed(AdminCoachesScreen.route, arguments: {'clubId': id});
    }
        
    void goToAthletes() { 
        Navigator.of(context).pushNamed(AdminAthletesScreen.route, arguments: {'clubId': id});
    }
    
    void goToTeams() { 
        Navigator.of(context).pushNamed(AdminTeamsScreen.route, arguments: {'clubId': id});
    }

    @override
    Widget build(BuildContext context) {
        return Scaffold(
            appBar: AppBar(title:const Text(AdminEditClubScreen.title)),
            body: Column(children: <Widget>[
                Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                        frm.Btn("Athletes", onPressed: ()=>goToAthletes()),
                        frm.Btn("Coaches", onPressed: ()=>goToCoaches()),
                        frm.Btn("Teams", onPressed: ()=>goToTeams()),
                    ],
                ),
                AcmeForm(
                    specs:AdminEditClubScreen.specs,
                    data: club,
                    buttons: [
                        AcmeButton(label:'Save', onPressed: updateClub),
                    ],
                ),
            ],)
        );
    }

    Future<void> getClub() async{
        final resp = await supabase
            .from('clubs')
            .select('*')
            .eq('id', id)
            .single()
            .execute();
        if (resp.error != null) {
            return;
        }
        setState((){
            club = resp.data ?? club;
        });
    }

    Future<Map?> updateClub() async{
        final resp = await supabase
            .from('clubs')
            .update(club)
            .match({'id': id})
            .single()
            .execute();
        if (resp.error != null) {
            return null;
        }
        return resp.data;
    }

}
