import 'package:flutter/material.dart';
//import 'package:collection/collection.dart'; // using mapIndexed
//import 'dart:collection';
//import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:acmemvp/components/acme_state.dart';
import 'package:acmemvp/utils/constants.dart';
import 'package:acmemvp/utils/builders/acmeform.dart';
//import './clubs/list.dart';
//import './settings.dart';

class AdminAddTeamScreen extends StatefulWidget {
    
    static const route = '/admin/club/add-team';
    static const title = 'Admin Teams - New Team';
    static const specs = {
        'inputs': {
            'name': {'label': 'Name', 'type': 'text'},
        }
    };
    
    const AdminAddTeamScreen({Key? key}): super(key:key);
    
    @override
    AdminAddTeamScreenState createState() => AdminAddTeamScreenState();
}


class AdminAddTeamScreenState extends AuthRequiredState<AdminAddTeamScreen> {
    
    late String clubId;
    var _loading = true; 
    Map team = AcmeForm.emptyData(AdminAddTeamScreen.specs);
    
    @override
    void didChangeDependencies(){
        super.didChangeDependencies();
        if(_loading){
            setState((){
                final args = getArgs();
                try { 
                    clubId = args['clubId']!; 
                } catch(e) { 
                    throw 'clubId is missing or null';
                }
                _loading = false;
            });
        }
    }

    @override
    Widget build(BuildContext context) {
        return Scaffold(
            appBar: AppBar(title:const Text(AdminAddTeamScreen.title)),
            body: Column(children: <Widget>[
                AcmeForm(
                    specs:AdminAddTeamScreen.specs,
                    data:team,
                    //onSave: (){
                    //    addTeam().then((data){
                    //        setState((){
                    //            if (data?['id'] != null) {
                    //                team = data!;
                    //            }
                    //        });
                    //    });
                    //},
                ),
            ],)
        );
    }

    Future<Map?> addTeam() async{
        final resp = await supabase
            .from('clubs')
            .upsert(team)
            .execute();
        if (resp.error != null) {
            return null;
        }
        return resp.data;
    }
}
