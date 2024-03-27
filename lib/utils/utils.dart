import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:acmemvp/models/main.dart' show Auth;

bool authenticate(BuildContext ctx) async {
    final auth = Provider.of<Auth>(ctx, listen: false);
    if (auth.authenticated){
        
    };
}
