
import 'package:flutter/material.dart';
//import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:acmemvp/components/acme_state.dart';
import 'package:acmemvp/utils/constants.dart';
import 'package:acmemvp/utils/forms.dart' as frm;
import 'package:acmemvp/screens/main.dart';


class AsCoach extends StatelessWidget {
    
    final List<Map> data; 
    static const title = 'Teams you coach';
    
    /* 
        [ {'coach_id', 'name', 'team', 'team_id', 'club', 'club_id' },... ]
    */
    
    const AsCoach(this.data, {Key? key}): super(key:key);

    @override
    Widget build(BuildContext context){
        return Column(
            children: [
                const Text(AsCoach.title), 
                Expanded(
                    child: ListView.builder(
                        itemCount: data.length,
                        itemBuilder: (context, index) {
                            final coach = data[index];
                            return Padding(
                                padding: const EdgeInsets.all(5),
                                child: frm.Btn(
                                    coach['team'], 
                                    onPressed: (){
                                        Navigator.of(context).pushNamed(
                                            CoachHomeScreen.route, arguments: coach
                                        );
                                    }
                                ),
                            );
                        },
                    ),
                ),
            ],
        );
    }
}
