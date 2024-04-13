import 'package:flutter/material.dart';
//import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:acmemvp/components/auth_required_state.dart';
import 'package:acmemvp/utils/constants.dart';
import 'package:acmemvp/utils/forms.dart' as frm;

class AthleteViewScreen extends StatefulWidget {
    
    static const route = '/athlete/view';
    static const title = 'Athlete View';
    const AthleteViewScreen({Key? key}): super(key:key);
    
    @override
    AthleteViewScreenState createState() => AthleteViewScreenState();
}

class AthleteViewScreenState extends AuthRequiredState<AthleteViewScreen> {
    
    @override
    Widget build(BuildContext context) {
        return Scaffold(
            appBar: AppBar(title:const Text(AthleteViewScreen.title)),
            body: Container(),
        );
    }
}
