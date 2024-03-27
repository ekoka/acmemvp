import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ProfileItem extends StatelessWidget {
    
    const ProfileItem({
        required this.profile, 
        required this.press, 
        Key? key
    }):super(key:key); 

    final Map<String, dynamic> profile;
    final VoidCallback press;

    @override
    Widget build(BuildContext context) {
        return InkWell(
            onTap: press,
            child: Row(
                children: [
                    SvgPicture.network(profile['picture'] ?? ''), 
                    SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Column(
                            children: [
                                Text("${profile['firstname']??''} ${profile['lastname']??''}"),
                                Text((profile['roles']??[]).join(", ")),
                            ],
                        ),
                    ),
                ],
            ),
        );
    }
}

class TeamItem extends StatelessWidget {
    
    const TeamItem({
        required this.team, 
        required this.press, 
        Key? key
    }):super(key:key); 

    final Map<String, dynamic> team;
    final VoidCallback press;

    @override
    Widget build(BuildContext context) {
        return InkWell(
            onTap: press,
            child: Row(
                children: [
                    SvgPicture.network(team['picture'] ?? ''),
                    SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Text(team['name']),
                    ),
                ],
            ),
        );
    }
}

class ClubItem extends StatelessWidget {
    
    const ClubItem({
        required this.club, 
        required this.press, 
        Key? key
    }):super(key:key); 

    final Map<String, dynamic> club;
    final VoidCallback press;

    @override
    Widget build(BuildContext context) {
        return InkWell(
            onTap: press,
            child: Row(
                children: [
                    SvgPicture.network(club['picture'] ?? ''),
                    Expanded(child:
                    SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Text(club['name']),
                    )),
                ],
            ),
        );
    }
}
