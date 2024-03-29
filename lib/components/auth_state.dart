import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:acmemvp/utils/constants.dart';

class AuthState<T extends StatefulWidget> extends SupabaseAuthState<T> {
  @override
  void onUnauthenticated() {
    if (mounted) {
        goToLogin(context);
    }
  }

  @override
  void onAuthenticated(Session session) {
      onAcmeAuthenticated();
  }

  void onAcmeAuthenticated() {
      // this callback is called from onAuthenticated(), but 
      // doesn't require to import the session to be defined
  }
  
  @override
  void onPasswordRecovery(Session session) {}

  @override
  void onErrorAuthenticating(String message) {
    context.showErrorSnackBar(message: message);
  }
}
