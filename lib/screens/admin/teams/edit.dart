import 'package:flutter/material.dart';
import 'package:collection/collection.dart'; // using mapIndexed
import 'dart:collection';
//import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:acmemvp/components/acme_state.dart';
import 'package:acmemvp/utils/constants.dart';
import 'package:acmemvp/utils/forms.dart' as frm;
import 'package:acmemvp/utils/builders/acmeform.dart';
//import './clubs/list.dart';
//import './settings.dart';

class AdminEditTeamScreen extends StatefulWidget {
    
    static const route = '/admin/club/team';
    static const title = 'Admin Teams - Edit';
    static const specs = {
        'inputs': {
            'name': {'label': 'Name', 'type': 'text'},
        }
    };
    
    const AdminEditTeamScreen({Key? key}): super(key:key);
    
    @override
    AdminEditTeamScreenState createState() => AdminEditTeamScreenState();
}

final emptyData = AcmeForm.emptyData(AdminEditTeamScreen.specs);

class AdminEditTeamScreenState extends AuthRequiredState<AdminEditTeamScreen> {
    
    late String id;
    var data = emptyData; 
    var _isLoading = true;

    @override
    void didChangeDependencies(){
        if (_isLoading){
            final args = getArgs();
            id = args['id']!;
            getTeam().then((club){
                setState((){
                    data = club ?? data;
                    _isLoading = false;
                });
            });
        }
        super.didChangeDependencies();
    }

    void goToTeams() { }
    
    @override
    Widget build(BuildContext context) {
        return Scaffold(
            appBar: AppBar(title:const Text(AdminEditTeamScreen.title)),
            body: Column(children: <Widget>[
                Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                        frm.Btn("Teams", onPressed: ()=>goToTeams()),
                    ],
                ),
                AcmeForm(
                    specs:AdminEditTeamScreen.specs,
                    data:data,
                    //onSave: (){},
                ),
            ],)
        );
    }

    void addTeam() async{
        final resp = await supabase
            .from('clubs')
            .upsert(data)
            .execute();
        if (resp.error != null) {
            return;
        }
        setState((){
            if (resp.data['id']!=null){
                data = resp.data;
            }
        });
    }

    Future<Map?> getTeam() async{
        final resp = await supabase
            .from('clubs')
            .select('*')
            .eq('id', id)
            .single()
            .execute();
        if (resp.error != null) {
            return null;
        }
        return resp.data;
    }

    void updateTeam() async{
        final resp = await supabase
            .from('clubs')
            .update(data)
            .match({'id': id})
            .execute();
        if (resp.error != null) {
            print(resp.error); 
            return;
        }
        print(resp.data);
    }

}
