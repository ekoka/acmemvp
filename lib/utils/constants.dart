import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter/material.dart';
import 'package:acmemvp/screens/main.dart' 
    show SplashScreen, RegistrationScreen, LoginScreen, AccountScreen;

final supabase = Supabase.instance.client;

extension ShowSnackBar on BuildContext {
  void showSnackBar({
    required String message,
    //Color backgroundColor = Colors.white,
    Color backgroundColor = Colors.green,
  }) {
    ScaffoldMessenger.of(this).showSnackBar(SnackBar(
      content: Text(message),
      backgroundColor: backgroundColor,
    ));
  }

  void showErrorSnackBar({required String message}) {
    showSnackBar(message: message, backgroundColor: Colors.red);
  }
}

void goToSplash(BuildContext context){
    Navigator.of(context)
        .pushNamedAndRemoveUntil(SplashScreen.route, (route)=>false);
}

void goToRegistration(context){
    Navigator.of(context)
        .pushNamedAndRemoveUntil(RegistrationScreen.route, (route)=>false);
}

void goToLogin(context){
    Navigator.of(context)
        .pushNamedAndRemoveUntil(LoginScreen.route, (route)=>false);
}
void goToAccount(context){
    Navigator.of(context)
        .pushNamedAndRemoveUntil(AccountScreen.route, (route) => false);
}

const circularProgressIndicator = Scaffold(
    body: Center(child: CircularProgressIndicator()),
);

