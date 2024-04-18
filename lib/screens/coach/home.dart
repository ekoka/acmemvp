import 'package:flutter/material.dart';
//import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:acmemvp/components/auth_required_state.dart';
import 'package:acmemvp/utils/constants.dart';
import 'package:acmemvp/utils/forms.dart' as frm;

class CoachHomeScreen extends StatefulWidget {
    
    static const route = '/coach/home';
    static const title = 'Coach Home';
    const CoachHomeScreen({Key? key}): super(key:key);
    
    @override
    CoachHomeScreenState createState() => CoachHomeScreenState();
}

class CoachHomeScreenState extends AuthRequiredState<CoachHomeScreen> {
    
    @override
    Widget build(BuildContext context) {
        return Scaffold(
            appBar: AppBar(title:const Text(CoachHomeScreen.title)),
            body: Container(),
        );
    }
}
