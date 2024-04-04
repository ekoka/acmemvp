import 'package:flutter/material.dart';
import 'package:collection/collection.dart'; // using mapIndexed
import 'dart:collection';
//import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:acmemvp/components/acme_state.dart';
import 'package:acmemvp/utils/constants.dart';
import 'package:acmemvp/utils/forms.dart' as frm;
import 'package:acmemvp/utils/builders/acmeform.dart';

class AdminAddAthleteScreen extends StatefulWidget {
    
    static const route = '/admin/club/add-athlete';
    static const title = 'Admin Athletes - New Athlete';
    static const specs = {
        'inputs': {
            'name': {'label': 'Name', 'type': 'text'},
        }
    };
    
    const AdminAddAthleteScreen({Key? key}): super(key:key);
    
    @override
    AdminAddAthleteScreenState createState() => AdminAddAthleteScreenState();
}

class AdminAddAthleteScreenState extends AuthRequiredState<AdminAddAthleteScreen> {
    
    var data = AcmeForm.emptyData(AdminAddAthleteScreen.specs);

    @override
    Widget build(BuildContext context) {
        return Scaffold(
            appBar: AppBar(title:const Text(AdminAddAthleteScreen.title)),
            body: Column(children: <Widget>[
                AcmeForm(
                    specs:AdminAddAthleteScreen.specs,
                    data:data,
                ),
            ],)
        );
    }

    void addAthlete() async{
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
