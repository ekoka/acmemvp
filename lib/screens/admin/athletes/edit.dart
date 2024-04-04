import 'package:acmemvp/components/acme_state.dart';
import 'package:acmemvp/utils/builders/acmeform.dart';
import 'package:acmemvp/utils/constants.dart';
import 'package:acmemvp/utils/forms.dart' as frm;
import 'package:flutter/material.dart';

class AdminEditAthleteScreen extends StatefulWidget {
    
    static const route = '/admin/club/athlete';
    static const title = 'Admin Athletes - Edit';
    static const specs = {
        'inputs': {
            'name': {'label': 'Name', 'type': 'text'},
        }
    };
    
    const AdminEditAthleteScreen({Key? key}): super(key:key);
    
    @override
    AdminEditAthleteScreenState createState() => AdminEditAthleteScreenState();
}

final emptyData = AcmeForm.emptyData(AdminEditAthleteScreen.specs);

class AdminEditAthleteScreenState extends AuthRequiredState<AdminEditAthleteScreen> {
    
    late String id;
    var data = emptyData; 
    var _isLoading = true;

    @override
    void didChangeDependencies(){
        if (_isLoading){
            final args = ModalRoute.of(context)?.settings.arguments as Map;
            id = args['id'];
            getAthlete().then((club){
                setState((){
                    data = club ?? data;
                    _isLoading = false;
                });
            });
        }
        super.didChangeDependencies();
    }

    void goToCoaches() { }
    void goToAthletes() { }
    void goToTeams() { }

    @override
    Widget build(BuildContext context) {
        return Scaffold(
            appBar: AppBar(title:const Text(AdminEditAthleteScreen.title)),
            body: Column(children: <Widget>[
                Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                        frm.Btn("Athletes", onPressed: ()=>goToAthletes()),
                        frm.Btn("Coaches", onPressed: ()=>goToCoaches()),
                        frm.Btn("Teams", onPressed: ()=>goToTeams()),
                    ],
                ),
                AcmeForm(
                    specs:AdminEditAthleteScreen.specs,
                    data:data,
                ),
            ],)
        );
    }

    void addAthlete() async{
        final resp = await supabase
            .from('clubs')
            .upsert(data)
            .execute();
        if (resp.error != null) {
            return;
        }
        setState((){
            if (resp.data['id']!=null){
                data = resp.data;
            }
        });
    }

    Future<Map?> getAthlete() async{
        final resp = await supabase
            .from('clubs')
            .select('*')
            .eq('id', id)
            .single()
            .execute();
        if (resp.error != null) {
            return null;
        }
        return resp.data;
    }

    void updateAthlete() async{
        final resp = await supabase
            .from('clubs')
            .update(data)
            .match({'id': id})
            .execute();
        if (resp.error != null) {
            print(resp.error); 
            return;
        }
        print(resp.data);
    }

}
