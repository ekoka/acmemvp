import 'package:flutter/material.dart';
//import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:acmemvp/components/auth_required_state.dart';
import 'package:acmemvp/utils/constants.dart';
import 'package:acmemvp/utils/forms.dart' as frm;

class TeamRosterScreen extends StatefulWidget {
    
    static const route = '/team/roster';
    static const title = 'Team Roster';
    const TeamRosterScreen({Key? key}): super(key:key);
    
    @override
    TeamRosterScreenState createState() => TeamRosterScreenState();
}

class TeamRosterScreenState extends AuthRequiredState<TeamRosterScreen> {
    
    @override
    Widget build(BuildContext context) {
        return Scaffold(
            appBar: AppBar(title:const Text(TeamRosterScreen.title)),
            body: Container(),
        );
    }
}
