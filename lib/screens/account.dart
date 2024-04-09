import 'package:flutter/material.dart';

import 'package:acmemvp/components/auth_required_state.dart';
import 'package:acmemvp/utils/constants.dart';

import './main.dart';

class AccountScreen extends StatefulWidget {
    
    static const route = '/account';
    const AccountScreen({Key? key}) : super(key: key);

    @override
    AccountScreenState createState() => AccountScreenState();
}

class AccountScreenState extends AuthRequiredState<AccountScreen> {
    
    final title = 'ACMEMVP';
    var _isAdmin = false;
    var _loading = true;

    @override
    void didChangeDependencies(){
        super.didChangeDependencies();
        if (!_loading) {
            return;
        }
        supabase.rpc('is_admin').execute().then((resp){
            if (resp.error != null){
                context.showErrorSnackBar(message:'Could not fetch roles');
                return;
            }
            setState(() {
                _isAdmin = resp.data;
                _loading = false;
            });
        });
    }

    @override
    Widget build(BuildContext context) {
        if (_loading) {
            return circularProgressIndicator;
        }
        
        if ( _isAdmin) {
            return const AdminHomeScreen();
        } else {
            return const ProfileHomeScreen();
        }
    }
}
