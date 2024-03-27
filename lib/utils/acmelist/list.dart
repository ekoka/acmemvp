import 'package:flutter/material.dart';

import './items.dart';

class AcmeProfileList extends StatelessWidget {

    const AcmeProfileList({
        required this.data, 
        required this.navAction, 
        Key? key,
    }):super(key:key);
    
    final List<dynamic> data; 
    final Function(String) navAction;

    @override
    Widget build(BuildContext context){
        return Expanded(
            child: ListView.builder(
                itemCount: data.length,
                itemBuilder: (context, index){
                    final profile =  data[index];
                    final String profileId =  profile['id'];
                    return ProfileItem(
                        profile: profile,
                        press: (){
                            navAction(profileId);
                        },
                    );
                },
            )
        );
    }
}

class AcmeTeamList extends StatelessWidget {

    const AcmeTeamList({
        required this.data, 
        required this.navAction, 
        Key? key,
    }):super(key:key);
    
    final List<dynamic> data;
    final Function(String) navAction;

    @override
    Widget build(BuildContext context){
        return Expanded(
            child: ListView.builder(
                itemCount: data.length,
                itemBuilder: (context, index){
                    final team = data[index];
                    final String teamId = team['id'];
                    return TeamItem(
                        team: team,
                        press: (){
                            navAction(teamId);
                        },
                    );
                },
            ),
        );
    }
}

class AcmeClubList extends StatelessWidget {

    const AcmeClubList({
        required this.data, 
        required this.navAction, 
        Key? key,
    }):super(key:key);
    
    final List<dynamic> data;
    final Function(String) navAction;

    @override
    Widget build(BuildContext context){
        return Expanded(
            child: ListView.builder(
                itemCount: data.length,
                itemBuilder: (context, index){
                    final club =  data[index];
                    final String clubId =  club['id'];
                    return ClubItem(
                        club: club,
                        press: (){
                            navAction(clubId);
                        },
                    );
                },
            ),
        );
    }
}
