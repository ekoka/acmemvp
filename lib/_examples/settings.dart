import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:acmemvp/utils/forms.dart' as frm;
import 'package:acmemvp/models/main.dart' show Auth;
import 'package:acmemvp/screens/coach/main.dart' show CoachHome;

//export './registration.dart' show Registration;

class AdminSettingsScreen extends StatefulWidget {

    static final route = '/admin/settings';

    const AdminSettingsScreen({Key? key}) : super(key:key);

    @override
    State<AdminSettingsScreen> createState() => _AdminSettingsScreenState();
}


/* 
   TODO: 
    - This is the App's Home page.
    - When directed here: 
    - if user already logged in
        - pull their role
        - redirect to home screen for their role
*/

class _AdminSettingsScreenState extends State<AdminSettingsScreen> {
    
    final title = 'Settings';
    var loading = false;
    Map<String, String> data = {"email": '', "password": ''};
    
    void didChangeDependencies() {
    }
    
    @override
    Widget build(BuildContext ctx) {
        return Scaffold(
            appBar: AppBar(title: Text(title)), 
            body: settingsForm(ctx),
        );
    }

    Future<void> saveForm (BuildContext ctx, FormState formState) async{
        if (!formState.validate()){ 
            // return if invalid
            print('invalid form');
            return;
        }
        formState.save(); // trigger form fields' `onSave` event
        setState((){
            loading = true;
        });
        final auth = Provider.of<Auth>(ctx, listen:false);
        try {
            //await auth.logIn(data['email']!, data['password']!);
            //} on HTTPError catch (err) {
            //    var msg = 'Authentication failed';
            //    if (err.toString().contains('EMAIL_EXISTS')) {
            //        errorMessage = 'This email address is already in use.';
            //    } else if (error.toString().contains('INVALID_EMAIL')) {
            //        errorMessage = 'This is not a valid email address';
            //    } else if (error.toString().contains('WEAK_PASSWORD')) {
            //        errorMessage = 'This password is too weak.';
            //    } else if (error.toString().contains('EMAIL_NOT_FOUND')) {
            //        errorMessage = 'Could not find a user with that email.';
            //    } else if (error.toString().contains('INVALID_PASSWORD')) {
            //        errorMessage = 'Invalid password.';
            //    }
            //}
        } catch (err) {
            print('Authentication failed');
        }
    }
    
    Form settingsForm(BuildContext ctx){
        final formKey = frm.Key();
        return Form(
            key: formKey,
            child: Container(
                padding: EdgeInsets.all(16.0),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                        frm.Email(onSaved: (value){
                            data['email'] = value==null ? '' : value;
                        }),
                        frm.box(10),
                        frm.Pwd(onSaved: (value){
                            data['password'] = value==null ? '': value ;
                        }),
                        frm.box(10),
                        frm.Submit(
                            "Log in", 
                            onPressed: () => saveForm(ctx, formKey.currentState!),
                        ),
                    ],
                ),
                width: 500,
            ),
        );
    }
}
