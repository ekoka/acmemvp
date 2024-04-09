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

class AdminEditCoachScreen extends StatefulWidget {
    
    static const route = '/admin/club/coach';
    static const title = 'Admin Coaches - Edit';
    static const specs = {
        'inputs': {
            'name': {'label': 'Name', 'type': 'text'},
        }
    };
    
    const AdminEditCoachScreen({Key? key}): super(key:key);
    
    @override
    AdminEditCoachScreenState createState() => AdminEditCoachScreenState();
}

final emptyData = AcmeForm.emptyData(AdminEditCoachScreen.specs);

class AdminEditCoachScreenState extends AuthRequiredState<AdminEditCoachScreen> {
    
    late String id;
    var data = emptyData; 
    var _isLoading = true;

    @override
    void didChangeDependencies(){
        if (_isLoading){
            final args = getArgs();
            id = args['id'];
            getCoach().then((club){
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
            appBar: AppBar(title:const Text(AdminEditCoachScreen.title)),
            body: Column(children: <Widget>[
                Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                        frm.Btn("Teams", onPressed: ()=>goToTeams()),
                    ],
                ),
                AcmeForm(
                    specs:AdminEditCoachScreen.specs,
                    data:data,
                    //onSave: (){},
                ),
            ],)
        );
    }

    void addCoach() async{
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

    Future<Map?> getCoach() async{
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

    void updateCoach() async{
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
