import 'package:flutter/material.dart';

import 'package:acmemvp/components/acme_state.dart';
import 'package:acmemvp/utils/constants.dart';
import 'package:acmemvp/utils/forms.dart' as frm;

import './main.dart';

class AdminHomeScreen extends StatefulWidget {
    
    static const route = '/admin/home';
    static const title = 'Admin Home';
    static const specs = <String, dynamic>{
        'fields': {'name': 'Name'},
    };
    
    const AdminHomeScreen({Key? key}): super(key:key);
    
    @override
    AdminHomeScreenState createState() => AdminHomeScreenState();
}

class AdminHomeScreenState extends AuthRequiredState<AdminHomeScreen> {
    
    var clubs = <dynamic>[]; 

    @override
    void didChangeDependencies(){
        super.didChangeDependencies();
    }

    @override
    Widget build(BuildContext context) {
        return Scaffold(
            appBar: AppBar(title:const Text(AdminHomeScreen.title)),
            body: Column(children: <Widget>[
                Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                        frm.Btn('Logout', onPressed: ()=>logOut(context)),
                    ],
                ),
                Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                        frm.Btn("Clubs", onPressed: ()=>Navigator.of(context).pushNamed(AdminClubsScreen.route)),
                    ],
                ),
            ],)
        );
    }

    void logOut(BuildContext context) {
        supabase.auth.signOut().then((response){
            final error = response.error;
            if (error != null) {
                context.showErrorSnackBar(message: error.message);
            }
            Navigator.of(context).pushReplacementNamed('/login');
        });
    }
}
