import 'package:flutter/material.dart';
//import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:acmemvp/components/auth_required_state.dart';
import 'package:acmemvp/utils/constants.dart';
import 'package:acmemvp/utils/forms.dart' as frm;

class CoachViewScreen extends StatefulWidget {
    
    static const route = '/coach/view';
    static const title = 'Coach View';
    const CoachViewScreen({Key? key}): super(key:key);
    
    @override
    CoachViewScreenState createState() => CoachViewScreenState();
}

class CoachViewScreenState extends AuthRequiredState<CoachViewScreen> {
    
    @override
    Widget build(BuildContext context) {
        return Scaffold(
            appBar: AppBar(title:const Text(CoachViewScreen.title)),
            body: Container(),
        );
    }
}
