import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ProfileItem extends StatelessWidget {
    
    const ProfileItem({
        this.firstname = '', 
        this.lastname = '', 
        this.picture,
        required this.roles, 
        required this.press, 
        Key? key
    }):super(key:key); 

    final String firstname;
    final String lastname;
    final String? picture;
    final List<String> roles;
    final VoidCallback press;

    @override
    Widget build(BuildContext context) {
        return InkWell(
            onTap: press,
            child: Row(
                children: [
                    SvgPicture.asset(picture ?? 'assets/icons/profile.svg'),
                    SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Column(
                            children: [
                                Text("$firstname $lastname"),
                                Text(roles.join(", ")),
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
        required this.name, 
        this.activity = '', 
        this.picture,
        required this.press, 
        Key? key
    }):super(key:key); 

    final String name;
    final String activity;
    final String? picture;
    final VoidCallback press;

    @override
    Widget build(BuildContext context) {
        return InkWell(
            onTap: press,
            child: Row(
                children: [
                    SvgPicture.asset(picture ?? 'assets/icons/team.svg'),
                    SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Text(name),
                    ),
                ],
            ),
        );
    }
}
