import 'package:flutter/material.dart';
//import 'package:supabase/supabase.dart';
//import 'package:provider/provider.dart' as prov;
//import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:atmamvp/utils/forms.dart' as frm;
import 'package:atmamvp/utils/constants.dart';
import 'package:atmamvp/components/auth_state.dart';

//import './registration.dart' show RegistrationScreen;
//import './registration.dart' show RegistrationScreen;

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  static const route = '/auth/login';

    @override
    LoginScreenState createState() => LoginScreenState();
    
}

class LoginScreenState extends AuthState<LoginScreen> {
    
    final title = 'Log in';
    var _loading = false;
    var data = <String, String>{"email": '', "password": ''};
    
    @override
    void initState(){
        super.initState();
        // TODO: if  user is logged in 
        // Navigator.of(context).pushNamedAndRemoveUntil(SplashScreen.route, (route)=>false)
        // or goToSplash(context);
        print(supabase.auth.currentSession);
    }
    
    @override
    Widget build(BuildContext context) {
        return Scaffold(
            appBar: AppBar(title: Text(title)), 
            body: loginForm(context),
        );
    }

    void login (FormState formState) {
        if (!formState.validate()){ 
            context.showErrorSnackBar(message: 'Invalid login');
            return;
        }
        if (_loading){
            return;
        }
        _loading = true;
        formState.save();
        supabase.auth.signIn(
            email: data['email']!,
            password: data['password']!,
        ).then((resp){
            if (resp.error != null) {
                context.showErrorSnackBar(message: resp.error!.message);
                setState((){
                    data['password'] = '';
                });
                return;
            } 
            context.showSnackBar(message: 'Check your email for login link!');
            goToSplash(context); // in constants.dart
        });
        setState((){
            _loading = false;
        });
    }
    

    Form loginForm(BuildContext ctx){
        final formKey = frm.Key();
        return Form(
            key: formKey,
            child: Container(
                padding: const EdgeInsets.all(16.0),
                width: 500,
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                        frm.Email(
                            initialValue: data['email'], 
                            onSaved: (value){
                                data['email'] = value ?? '';
                            },
                        ),
                        frm.box(10),
                        frm.Pwd(
                            initialValue: data['password'], 
                            onSaved: (value){
                                data['password'] = value ?? '';
                            },
                        ),
                        frm.box(10),
                        Row(children:[
                            frm.Submit("Log in",
                                onPressed: _loading ? null : () { 
                                    login(formKey.currentState!);
                                },
                            ),
                            frm.Btn("Or register", 
                                onPressed: () { 
                                    //stopAuthObserver();
                                    goToRegistration(ctx);
                                },
                            ),
                        ],)
                    ],
                ),
            ),
        );
    }
}

