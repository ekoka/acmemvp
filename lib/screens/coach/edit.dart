import 'package:flutter/material.dart';
//import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:acmemvp/components/auth_required_state.dart';
import 'package:acmemvp/utils/constants.dart';
import 'package:acmemvp/utils/forms.dart' as frm;

class CoachEditScreen extends StatefulWidget {
    
    static const route = '/coach/edit';
    static const title = 'Coach Edit';
    const CoachEditScreen({Key? key}): super(key:key);
    
    @override
    CoachEditScreenState createState() => CoachEditScreenState();
}

class CoachEditScreenState extends AuthRequiredState<CoachEditScreen> {
    
    @override
    Widget build(BuildContext context) {
        return Scaffold(
            appBar: AppBar(title:const Text(CoachEditScreen.title)),
            body: Container(),
        );
    }
}
