import 'package:flutter/material.dart';
import 'package:acmemvp/utils/constants.dart';

import 'package:acmemvp/utils/forms.dart' as frm;

class RegistrationScreen extends StatefulWidget {

    static const route = '/auth/registration';
    
    const RegistrationScreen({Key? key}) : super(key:key);

    @override
    State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
    
    final title = 'Register';
    var _isLoading = false;
    var data = <String, String>{'email': '', 'password': ''};

    @override
    Widget build(BuildContext ctx) {
        return Scaffold(
            appBar: AppBar(title: Text(title)), 
            body: registrationForm(ctx),
        );
    }

    void register (FormState formState) {
        setState((){
            _isLoading = true;
        });
        if (!formState.validate()){ 
            context.showErrorSnackBar(message: 'Invalid');
            return;
        }
        formState.save();
        supabase.auth.signUp(data['email']!, data['password']!).then((resp){
            setState((){
                _isLoading = false;
            });
            if (resp.error != null) {
                context.showErrorSnackBar(message: resp.error!.message);
                return;
            } 
            context.showSnackBar(message: 'Success!');
            goToSplash(context);
        });
    }

    Form registrationForm(BuildContext ctx){
        final formKey = frm.Key();
        return Form(
            key: formKey,
            child: Container(
                padding: const EdgeInsets.all(16.0),
                width: 500,
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                        frm.Email(onSaved: (value){
                            data['email'] = value ?? '';
                        }),
                        frm.box(10),
                        frm.Pwd(onSaved: (value){
                            data['password'] = value ?? '';
                        }),
                        frm.box(10),
                        Row(children:[
                            frm.Submit(
                                'Register',
                                onPressed: _isLoading ? null : () {
                                    register(formKey.currentState!);
                                },
                            ),
                            frm.Btn(
                                'Or log in', 
                                onPressed: () {
                                    goToLogin(ctx);
                                },
                            ),
                        ]),
                    ],
                ),
            ),
        );
    }
}
