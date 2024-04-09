import 'package:flutter/material.dart';
//import 'package:collection/collection.dart'; // using mapIndexed
//import 'dart:collection';
//import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:acmemvp/components/acme_state.dart';
import 'package:acmemvp/utils/constants.dart';
import 'package:acmemvp/utils/forms.dart' as frm;
import 'package:acmemvp/utils/builders/list.dart';

import './edit.dart' show AdminEditCoachScreen;
//import './settings.dart';

class AdminCoachesScreen extends StatefulWidget {
    
    static const route = '/admin/club/coaches';
    static const title = 'Admin Coaches';
    static final specs = <String, dynamic>{
        'fields': {
            'id': {'label':'ID', 'fnc':[AcmeFunc.trim]},
            'profile_id':{'label':'Profile','fnc': [(v)=>(v??''), AcmeFunc.trim,], },
            'name': 'Name', 
            'active': {'label':'Active', 'fnc': [(v)=>(v??false), (v)=>(v?'yes':'no')]}
        },
    };
    
    const AdminCoachesScreen({Key? key}): super(key:key);
    
    @override
    AdminCoachesScreenState createState() => AdminCoachesScreenState();
}

class AdminCoachesScreenState extends AuthRequiredState<AdminCoachesScreen> {
    
    var coaches = <dynamic>[];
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
        getCoaches();
    }

    @override
    Widget build(BuildContext context) {
        return Scaffold(
            appBar: AppBar(title:const Text(AdminCoachesScreen.title)),
            body: Column(children: <Widget>[
                Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                        //frm.RouteLink('Settings', AdminSettingsScreen.route, ctx),
                        frm.Btn('Logout', onPressed: ()=>logOut(context)),
                        //frm.RouteLink('Manage coaches', AdminCoachesScreen.route, context),
                    ],
                ),
                Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                        frm.Btn("Refresh", onPressed: ()=>getCoaches()),
                        frm.Btn("Add club", onPressed: ()=>addCoach()),
                    ],
                ),
                coachesTable(),
                ///currentCoach(),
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
    
    void addCoach() async{
        final resp = await supabase
            .from('coaches')
            .insert([
                {'name': 'foo22'},
            ])
            .execute();
        if (resp.error != null) {
            print(resp.error); 
            return;
        }
        setState((){
            coaches.addAll(resp.data);
        });
    }

    Future<void> getCoaches() async{
        final resp = await supabase
            .rpc('get_club_coaches', params:{'club_id': clubId})
            .select('*')
            .limit(3)
            .execute();
        //final resp = await supabase
        //    .from('coaches')
        //    .select('*')
        //    .execute();
        if (resp.error != null) {
            return;
        }
        setState(() {
            coaches = resp.data;
            print(coaches);
        });
    }

    Future<bool> deleteCoach(String id) async{
        return supabase
            .from('coaches')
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

    Widget coachesTable(){
        return AcmeTable(
            specs:AdminCoachesScreen.specs,
            data:coaches,
            actions: <AcmeRowAction>[
                AcmeRowAction(
                    label: 'Edit',
                    icon: const Icon(Icons.edit), 
                    action: (data, index) async {
                        Navigator.of(context).pushNamed(
                            AdminEditCoachScreen.route,
                            arguments:{"id": data['id']},
                        );
                    }
                ),
                AcmeRowAction(
                    label: 'Delete', 
                    icon: const Icon(Icons.delete), 
                    action: (data, index) async {
                        return await deleteCoach(data['id']);
                    }
                ),
            ],
        );
    }

}
