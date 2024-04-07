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

class AdminAddClubScreen extends StatefulWidget {
    
    static const route = '/admin/clubs/add';
    static const title = 'Admin Clubs - New Club';
    static const specs = {
        'inputs': {
            'name': {'label': 'Name', 'type': 'text'},
        }
    };
    
    const AdminAddClubScreen({Key? key}): super(key:key);
    
    @override
    AdminAddClubScreenState createState() => AdminAddClubScreenState();
}

class AdminAddClubScreenState extends AuthRequiredState<AdminAddClubScreen> {
    
    var data = AcmeForm.emptyData(AdminAddClubScreen.specs);

    @override
    Widget build(BuildContext context) {
        return Scaffold(
            appBar: AppBar(title:const Text(AdminAddClubScreen.title)),
            body: Column(children: <Widget>[
                AcmeForm(
                    specs:AdminAddClubScreen.specs,
                    data:data,
                    buttons: [
                        AcmeButton(
                            label: 'Add',
                            onPressed: addClub,
                        )
                    ]
                ),
            ],)
        );
    }

    void addClub() async{
        final resp = await supabase
            .from('clubs')
            .insert(data)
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
