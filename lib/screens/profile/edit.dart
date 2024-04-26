import 'package:flutter/material.dart';
//import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:acmemvp/components/auth_required_state.dart';
import 'package:acmemvp/utils/constants.dart';
import 'package:acmemvp/utils/forms.dart' as frm;

class ProfileEditScreen extends StatefulWidget {
    
    static const route = '/profile/edit';
    static const title = 'Profile Home';
    const ProfileEditScreen({Key? key}): super(key:key);
    
    @override
    ProfileEditScreenState createState() => ProfileEditScreenState();
}

class ProfileEditScreenState extends AuthRequiredState<ProfileEditScreen> {
    
    @override
    Widget build(BuildContext context) {
        return Scaffold(
            appBar: AppBar(title:const Text(ProfileEditScreen.title)),
            body: Container(),
        );
    }
}

//- upload profile picture
