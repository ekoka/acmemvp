import 'package:flutter/material.dart';
import 'package:collection/collection.dart'; // using mapIndexed
import 'dart:collection';
//import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:acmemvp/components/acme_state.dart';
import 'package:acmemvp/utils/constants.dart';
import 'package:acmemvp/utils/builders/acmeform.dart';
//import './clubs/list.dart';
//import './settings.dart';

class AdminAddCoachScreen extends StatefulWidget {
    
    static const route = '/admin/club/add-coach';
    static const title = 'Admin Coaches - New Coach';
    static const specs = {
        'inputs': {
            'name': {'label': 'Name', 'type': 'text'},
        }
    };
    
    const AdminAddCoachScreen({Key? key}): super(key:key);
    
    @override
    AdminAddCoachScreenState createState() => AdminAddCoachScreenState();
}

class AdminAddCoachScreenState extends AuthRequiredState<AdminAddCoachScreen> {
    
    var data = AcmeForm.emptyData(AdminAddCoachScreen.specs);

    @override
    Widget build(BuildContext context) {
        return Scaffold(
            appBar: AppBar(title:const Text(AdminAddCoachScreen.title)),
            body: Column(children: <Widget>[
                AcmeForm(
                    specs:AdminAddCoachScreen.specs,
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
}
