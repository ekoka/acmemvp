
import 'package:flutter/material.dart';
//import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:acmemvp/components/acme_state.dart';
import 'package:acmemvp/utils/constants.dart';
import 'package:acmemvp/utils/forms.dart' as frm;
import 'package:acmemvp/screens/main.dart';


class AsAthlete extends StatelessWidget {
    
    final List<Map> data; 
    static const title = 'Teams you play for';
    
    /* 
        [ {'athlete_id', 'name', 'team', 'team_id', 'club', 'club_id' },... ]
    */
    
    const AsAthlete(this.data, {Key? key}): super(key:key);

    @override
    Widget build(BuildContext context){
        return Column(
            children: [
                const Text(AsAthlete.title), 
                Expanded(
                    child: ListView.builder(
                        itemCount: data.length,
                        itemBuilder: (context, index) {
                            final athlete = data[index];
                            return Padding(
                                padding: const EdgeInsets.all(5),
                                child: frm.Btn(
                                    athlete['team'], 
                                    onPressed: (){
                                        Navigator.of(context).pushNamed(
                                            AthleteHomeScreen.route, arguments: athlete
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
