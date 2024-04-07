import 'package:flutter/material.dart';
//import 'package:collection/collection.dart'; // using mapIndexed
//import 'dart:collection';
//import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:acmemvp/components/acme_state.dart';
import 'package:acmemvp/utils/constants.dart';
import 'package:acmemvp/utils/forms.dart' as frm;
import 'package:acmemvp/utils/acmelist.dart';

import './main.dart' show AdminEditClubScreen, AdminAddClubScreen;

class AdminClubsScreen extends StatefulWidget {
    
    static const route = '/admin/clubs';
    static const title = 'Admin Clubs';
    //static const specs = <String, dynamic>{
    //    'fields': {'name': 'Name'},
    //};
    
    const AdminClubsScreen({Key? key}): super(key:key);
    
    @override
    AdminClubsScreenState createState() => AdminClubsScreenState();
}

class AdminClubsScreenState extends AuthRequiredState<AdminClubsScreen> {
    
    var clubs = <dynamic>[]; 
    //MapEntry<int, Map<String, dynamic>>? _removedRow;
    Map<String, dynamic>? _currentClub;
    var _loading = true;

    @override
    Widget build(BuildContext context) {
        return Scaffold(
            appBar: AppBar(title:const Text(AdminClubsScreen.title)),
            body: Column(children: <Widget>[
                Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                        frm.Btn('Logout', onPressed: ()=>logOut(context)),
                    ],
                ),
                Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                        frm.Btn("Refresh", onPressed: ()=>getClubs()),
                        frm.Btn("Add club", onPressed: (){
                            Navigator.of(context).pushNamed(
                                AdminAddClubScreen.route
                            ).then((_)=>getClubs());
                        }),
                    ],
                ),
                AcmeClubList(
                    data: clubs,
                    navAction: (clubId){
                        Navigator.of(context).pushNamed(
                            AdminEditClubScreen.route, 
                            arguments:{"id": clubId}
                        ); 
                    }
                )
                //AcmeTable(
                //    specs:AdminClubsScreen.specs,
                //    data:clubs,
                //    actions: <AcmeRowAction>[
                //        AcmeRowAction(
                //            label: 'Edit',
                //            icon: const Icon(Icons.edit), 
                //            action: (data, index) async {
                //                Navigator.of(context).pushNamed(
                //                    AdminEditClubScreen.route,
                //                    arguments:{"id": data['id']},
                //                ).then((_){
                //                    getClubs();
                //                });
                //            }
                //        ),
                //        AcmeRowAction(
                //            label: 'Delete', 
                //            icon: const Icon(Icons.delete), 
                //            action: (data, index) async {
                //                return await deleteClub(data['id']);
                //            }
                //        ),
                //    ],
                //),
            ],)
        );
    }

    @override
    void didChangeDependencies(){
        super.didChangeDependencies();
        if (!_loading) {
            return; 
        }
        _loading = false;
        getClubs();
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
    
    //void addClub() async{
    //    final resp = await supabase
    //        .from('clubs')
    //        .insert([
    //            {'name': 'foo22'},
    //        ])
    //        .execute();
    //    if (resp.error != null) {
    //        return;
    //    }
    //    setState((){
    //        clubs.addAll(resp.data);
    //    });
    //}

    Future<void> getClubs() async{
        final resp = await supabase
            .from('clubs')
            .select('*')
            .execute();
        if (resp.error != null) {
            return;
        }
        setState(() {
            clubs = resp.data ?? clubs;
        });
    }

    void getClub(String id) async{
        final resp = await supabase
            .from('clubs')
            .select('*')
            .eq('id', id)
            .execute();
        if (resp.error != null) {
            return;
        }
        setState((){
            _currentClub = resp.data;
        });
    }

    void updateClub(String id) async{
        final resp = await supabase
            .from('clubs')
            .update({'name': 'bar33'})
            .match({'id': id})
            .execute();
        if (resp.error != null) {
            print(resp.error); 
            return;
        }
        print(resp.data);
    }

    Future<bool> deleteClub(String id) async{
        var deleted = await _deleteClubCoaches(id);
        if (deleted) {
            deleted = await _deleteClubAthletes(id); 
        }
        if (deleted) {
            return await _deleteClub(id);
        }
        return false;
    }
    
    Future<bool> _deleteClubCoaches (String clubId) async{
        final resp = await supabase
            .from('coaches')
            .delete()
            .match({'club_id': clubId})
            .execute();
        if (resp.error != null) {
            return false;
        } 
        return true;
    }

    Future<bool> _deleteClubAthletes (String clubId) async {
        final resp = await supabase
            .from('athletes')
            .delete()
            .match({'club_id': clubId})
            .execute();
        if (resp.error != null) {
            return false;
        } 
        return true;
    }

    Future<bool> _deleteClub (String id) {
        return supabase
            .from('clubs')
            .delete()
            .match({'id': id})
            .execute()
        .then((resp){
            if (resp.error != null) {
                return false;
                //restoreRow();
            } 
            return true;
        });
    } 

    //void restoreRow(){
    //    setState((){
    //        final r = _removedRow;
    //        if (r != null){
    //            clubs.insert(r.key, r.value);
    //        }
    //    });
    //}

    ///void removeRow(index){
    ///    setState((){
    ///        //_removedRow = MapEntry(index, clubs[index]);
    ///        clubs.removeAt(index);
    ///    });
    ///}

    //Widget currentClub() {
    //    final t = _currentClub ?? {};
    //    final formKey = frm.Key();
    //    return Form(
    //        key: formKey,
    //        child: Column(
    //            children: <Widget>[
    //                TextFormField(
    //                    decoration: const InputDecoration(labelText: 'Name'),
    //                    initialValue: t['name'] ?? '', 
    //                    onSaved:(value){ t['name'] = value ?? '';},
    //                ),
    //            ],
    //        )
    //    );
    //} 
}
