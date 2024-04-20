import 'package:flutter/material.dart';
//import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:acmemvp/components/auth_required_state.dart';
import 'package:acmemvp/utils/constants.dart';
import 'package:acmemvp/utils/forms.dart' as frm;

class TeamViewScreen extends StatefulWidget {
    
    static const route = '/team/view';
    static const title = 'Team View';
    const TeamViewScreen({Key? key}): super(key:key);
    
    @override
    TeamViewScreenState createState() => TeamViewScreenState();
}

class TeamViewScreenState extends AuthRequiredState<TeamViewScreen> {
    
    @override
    Widget build(BuildContext context) {
        return Scaffold(
            appBar: AppBar(title:const Text(TeamViewScreen.title)),
            body: Container(),
        );
    }
}
