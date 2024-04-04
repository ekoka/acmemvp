
import 'package:flutter/material.dart';
//import 'package:collection/collection.dart'; // using mapIndexed
//import 'dart:collection';
//import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:acmemvp/components/acme_state.dart';
import 'package:acmemvp/utils/constants.dart';
import 'package:acmemvp/utils/forms.dart' as frm;
import 'package:acmemvp/utils/acmelist.dart';

import './edit.dart' show AdminEditAthleteScreen;
//import './settings.dart';

class AdminAthletesScreen extends StatefulWidget {
    
    static const route = '/admin/club/athletes';
    static const title = 'Admin Athletes';
    ///static final specs = <String, dynamic>{
    ///    'fields': {
    ///        'id': {'label':'ID', 'fnc':[AcmeFunc.trim]},
    ///        'profile_id':{'label':'Profile','fnc': [(v)=>(v??''), AcmeFunc.trim,], },
    ///        'name': 'Name', 
    ///        'active': {'label':'Active', 'fnc': [(v)=>(v??false), (v)=>(v?'yes':'no')]}
    ///    },
    ///};
    
    const AdminAthletesScreen({Key? key}): super(key:key);
    
    @override
    AdminAthletesScreenState createState() => AdminAthletesScreenState();
}

class AdminAthletesScreenState extends AuthRequiredState<AdminAthletesScreen> {
    
    var athletes = <dynamic>[];
    late String clubId;
    var _loading = true;

    @override
    void didChangeDependencies(){
        super.didChangeDependencies();
        if (!_loading){
            return;
        }
        _loading = false;
        final args = getArgs();
        clubId = args['clubId']!;
        getAthletes();
    }

    @override
    Widget build(BuildContext context) {
        return Scaffold(
            appBar: AppBar(title:const Text(AdminAthletesScreen.title)),
            body: Column(children: <Widget>[
                Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                        //frm.RouteLink('Settings', AdminSettingsScreen.route, ctx),
                        frm.Btn('Logout', onPressed: ()=>logOut(context)),
                        //frm.RouteLink('Manage athletes', AdminAthletesScreen.route, context),
                    ],
                ),
                Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                        frm.Btn("Refresh", onPressed: ()=>getAthletes()),
                        frm.Btn("Add athlete", onPressed: ()=>addAthlete()),
                    ],
                ),
                AcmeProfileList(
                    data: athletes,
                    navAction: (athleteId){
                        Navigator.of(context).pushNamed(
                            AdminEditAthleteScreen.route,
                            arguments:{"id": athleteId},
                        );
                    }
                ), 
                //athletesTable(),
            ],)
        );
    }

    void logOut(BuildContext context) {
        supabase.auth.signOut().then((response){
            final error = response.error;
            if (error != null) {
                context.showErrorSnackBar(message: error.message);
            }
            Navigator.of(context).pushReplacementNamed('/login');
        });
    }
    
    void addAthlete() async{
        final resp = await supabase
            .from('athletes')
            .insert([
                {'name': 'foo22'},
            ])
            .execute();
        if (resp.error != null) {
            print(resp.error); 
            return;
        }
        setState((){
            athletes.addAll(resp.data);
        });
    }

    Future<void> getAthletes() async{
        //final resp = await supabase
        //    .rpc('get_club_athletes', params:{'club_id': clubId})
        //    .select('*')
        //    .limit(3)
        //    .execute();
        final resp = await supabase
            .from('athletes')
            .select('*')
            .execute();
        if (resp.error != null) {
            return;
        }
        setState(() {
            athletes = resp.data;
            print(athletes);
        });
    }

    Future<bool> deleteAthlete(String id) async{
        return supabase
            .from('athletes')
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

    //Widget athletesTable(){
    //    return AcmeTable(
    //        specs:AdminAthletesScreen.specs,
    //        data:athletes,
    //        actions: <AcmeRowAction>[
    //            AcmeRowAction(
    //                label: 'Edit',
    //                icon: const Icon(Icons.edit), 
    //                action: (data, index) async {
    //                    Navigator.of(context).pushNamed(
    //                        AdminEditAthleteScreen.route,
    //                        arguments:{"id": data['id']},
    //                    );
    //                }
    //            ),
    //            AcmeRowAction(
    //                label: 'Delete', 
    //                icon: const Icon(Icons.delete), 
    //                action: (data, index) async {
    //                    return await deleteAthlete(data['id']);
    //                }
    //            ),
    //        ],
    //    );
    //}
}
