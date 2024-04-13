import 'package:flutter/material.dart';
//import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:acmemvp/components/auth_required_state.dart';
import 'package:acmemvp/utils/constants.dart';
import 'package:acmemvp/utils/forms.dart' as frm;

class AthleteHomeScreen extends StatefulWidget {
    
    static const route = '/athlete/home';
    static const title = 'Athlete Home';
    const AthleteHomeScreen({Key? key}): super(key:key);
    
    @override
    AthleteHomeScreenState createState() => AthleteHomeScreenState();
}

class AthleteHomeScreenState extends AuthRequiredState<AthleteHomeScreen> {
    
    @override
    Widget build(BuildContext context) {
        return Scaffold(
            appBar: AppBar(title:const Text(AthleteHomeScreen.title)),
            body: Container(),
        );
    }
}
