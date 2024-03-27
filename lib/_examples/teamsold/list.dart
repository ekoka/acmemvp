import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:acmemvp/utils/forms.dart' as frm;
import 'package:acmemvp/models/main.dart' show Teams, Team;

import './form.dart' show AdminTeamForm;

class AdminTeamsScreen extends StatefulWidget {
    
    static const route = '/admin/teams'; 

    const AdminTeamsScreen({Key? key}): super(key:key);

    @override
    State<AdminTeamsScreen> createState() => _AdminTeamsScreenState();
} 

class _AdminTeamsScreenState extends State<AdminTeamsScreen> {

    final title = 'Teams';
    List<Team> teams = [];
    
    void didChangeDependencies() {
        final model = Provider.of<Teams>(context);
        model.getAll().then((result){
            setState(() {
                teams = result;
            });
        });
    }
            
    @override
    Widget build(BuildContext ctx) {
        return Scaffold(
            appBar: AppBar(title:Text(title)),
            body: Container(
                child: Column(
                    children: [
                        ...teams.map((data) { 
                        String? label = data.name;
                        return frm.Btn(
                            label == null ? '' : label,
                            onPressed:(){
                                Navigator.of(ctx).pushNamed(
                                    AdminTeamForm.route, 
                                    arguments: {"teamId":data.teamId,}
                                );
                            }
                        );
                    }),
                    frm.Btn('Add team', onPressed: (){
                        Navigator.of(ctx).pushNamed(AdminTeamForm.route);
                    }),
                    ],
                )
            ),
        );
    }
}
