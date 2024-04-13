import 'package:flutter/material.dart';
//import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:acmemvp/components/auth_required_state.dart';
import 'package:acmemvp/utils/constants.dart';
import 'package:acmemvp/utils/forms.dart' as frm;

class AthleteEditScreen extends StatefulWidget {
    
    static const route = '/athlete/edit';
    static const title = 'Athlete Edit';
    const AthleteEditScreen({Key? key}): super(key:key);
    
    @override
    AthleteEditScreenState createState() => AthleteEditScreenState();
}

class AthleteEditScreenState extends AuthRequiredState<AthleteEditScreen> {
    
    @override
    Widget build(BuildContext context) {
        return Scaffold(
            appBar: AppBar(title:const Text(AthleteEditScreen.title)),
            body: Container(),
        );
    }
}
