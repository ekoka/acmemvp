import 'package:flutter/material.dart';
//import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:acmemvp/components/acme_state.dart';
import 'package:acmemvp/utils/constants.dart';
import 'package:acmemvp/utils/forms.dart' as frm;

import './widgets/as_coach.dart';
import './widgets/as_athlete.dart';
import './widgets/activate_key.dart';


class ProfileHomeScreen extends StatefulWidget {
    
    static const route = '/profile/home';
    static const title = 'Profile Home';
    const ProfileHomeScreen({Key? key}): super(key:key);
    
    @override
    ProfileHomeScreenState createState() => ProfileHomeScreenState();
}

class ProfileHomeScreenState extends AuthRequiredState<ProfileHomeScreen> {
    
    var _loading = true;
    late List<Map> athletes = [];
    late List<Map> coaches = [];

    @override
    void didChangeDependencies(){
        super.didChangeDependencies();
        if(!_loading){
            return;
        }
        late List<Map> athletes;
        late List<Map> coaches;
        getAthletes().then((data){
            athletes = data ?? this.athletes;
            return getCoaches();
        }).then((data){
           coaches = data ?? this.coaches; 
            setState((){
                _loading = false;
                this.athletes = athletes;
                this.coaches = coaches;
            });
        });
    }

    Future<List<Map>?> getAthletes() async{
        final resp = await supabase
            .rpc('get_profile_athletes')
            .select()
            .execute();
        if (resp.error != null) {
            return null;
        }
        return resp.data ?? athletes;
    }
    
    Future<List<Map>?> getCoaches() async{
        final resp = await supabase
            .rpc('get_profile_coaches')
            .select()
            .execute();
        if (resp.error != null) {
            return null;
        }
        return resp.data ?? coaches;
    }
    
    @override
    Widget build(BuildContext context) {
        return Scaffold(
            appBar: AppBar(title:const Text(ProfileHomeScreen.title)),
            body: Column(children: <Widget>[
                Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                        frm.Btn('Logout', onPressed: ()=>logOut(context)),
                    ],
                ),
                if (coaches.isNotEmpty) AsCoach(coaches),
                if (athletes.isNotEmpty) AsAthlete(athletes),
                AcmeKeyActivation(
                    onActivation: (v) {
                        context.showSnackBar(message: 'key $v activated');
                        //context.showErrorSnackBar(message: 'key $v activated');
                        //print('key $v activated');
                    }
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
