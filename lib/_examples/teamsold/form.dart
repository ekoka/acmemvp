import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:acmemvp/utils/forms.dart' as frm;
import 'package:acmemvp/models/main.dart' show Teams, Team, Auth;

import './list.dart';

//export './registration.dart' show Registration;

class AdminTeamForm extends StatefulWidget {

    static final route = '/admin/team/form';

    const AdminTeamForm({Key? key}) : super(key:key);

    @override
    State<AdminTeamForm> createState() => _AdminTeamFormState();
    
}

class _AdminTeamFormState extends State<AdminTeamForm> {
    
    final title = 'Admin Team';
    Team? team;
    
    void didChangeDependencies() {
        final args = (ModalRoute.of(context)?.settings.arguments) as Map?;
        final teams = Provider.of<Teams>(context, listen:false);
        final teamId = args?['teamId'];
        if (teamId != null) {
            teams.getTeam(teamId).then(setTeam);
        } else {
            setTeam(Team());
        }
    }

    void setTeam(Team? t){
        if (t == null) {
            t = Team();
        }
        setState(() {
            team = t;
        });
    }
    
    @override
    Widget build(BuildContext ctx) {
        return Scaffold(
            appBar: AppBar(title: Text(title)), 
            body: teamForm(ctx),
        );
    }

    Future<void> addTeam (BuildContext ctx, FormState formState) async {
        if (!formState.validate()){ 
            print('invalid form');
            return;
        }
        formState.save();
        final teams = Provider.of<Teams>(ctx, listen:false);
        try {
            await teams.saveTeam(team!);
            setState((){ });
        } catch (err) {
            print(err);
        }
    }
    
    Form teamForm(BuildContext ctx){
        final formKey = frm.Key();
        return Form(
            key: formKey,
            child: Container(
                padding: EdgeInsets.all(16.0),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                        frm.Txt('Name', 
                            value: team?.name,
                            onSaved: (value){
                            team?.name = value==null ? '' : value;
                        }),
                        frm.box(10),
                        frm.Txt('Activity', 
                            value: team?.activity_type,
                            onSaved: (value){
                            team?.activity_type = value==null ? '': value ;
                        }),
                        frm.box(10),
                        frm.Submit(
                            'Save', 
                            onPressed: () => addTeam(ctx, formKey.currentState!),
                        ),
                    ],
                ),
                width: 500,
            ),
        );
    }
}

