import 'package:flutter/material.dart';

import 'package:acmemvp/components/auth_state.dart';
import 'package:acmemvp/utils/constants.dart';

class SplashScreen extends StatefulWidget {
    
  static const route = '/splash';
  const SplashScreen({Key? key}) : super(key: key);

  @override
  SplashScreenState createState() => SplashScreenState();
}

class SplashScreenState extends AuthState<SplashScreen> {
    
  @override
  void initState() {
    // recoverSupabaseSession() will initiate onAuthenticate(), which in turn will 
    // call onAcmeAuthenticated() below.
    recoverSupabaseSession(); 
    super.initState();
  }
  
  @override
  void onAcmeAuthenticated() {
      super.onAcmeAuthenticated();
        if (mounted) {
            goToAccount(context);
        }
  }
  
  @override
  Widget build(BuildContext context) {
      return circularProgressIndicator;
  }
}
