import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:atmamvp/utils/constants.dart';
import 'package:flutter/foundation.dart';

import 'package:supabase/supabase.dart';
    
//import './services.dart' show APIKeys;
//import './users.dart' show Users, User; // ParentProfile, AthleteProfile, AdminProfile;
import './users.dart' as usr; // ParentProfile, AthleteProfile, AdminProfile;

class Auth with ChangeNotifier {
    
    String? _userId;
    String? _token;
    DateTime? _tokenExpiry;
    String? _refreshToken;
    String? _role;

    bool get authenticated { 
        if (_tokenExpiry != null &&
            _tokenExpiry!.isAfter(DateTime.now())) {
            return _token!=null;
        }
        return false;
    }

    String? get token {
        if (authenticated) {
            return _token;
        }
        return null;
    }

    String? get userId {
        if (authenticated) {
            return _userId;
        }
        return null;
    }

    Future<void> register(String email, String password) async {
        final req = json.encode({
            'email': email, 	       
            'password': password,	    
            'returnSecureToken': true,
        });
        
        //final url = Uri.parse(AuthURLs.registerNewUser);
        final url = Uri.parse('someurl');
        try {
            final resp = await http.post(url, body: req);
            // TODO: handle errors here
            if (resp.statusCode!=200) {
                throw Exception('Registration failed');
            }
            final data = jsonDecode(resp.body);
            _populate(data);
            // TODO: make this step part of the previous POST
            //final users = Users(this);
            final user = usr.User(this.userId!);
            await usr.Users.save(user, this.token!);
            notifyListeners();
        } catch (err) {
            print('error');
            print(err);
        }
    }

    Future<void> logInWithEmail(String email) async {
        try {
            final resp = await supabase.auth.signIn(
                email: email,
                options: AuthOptions(
                    redirectTo: kIsWeb // in flutter/foundation
                        ? null
                        : 'io.supabase.flutterquickstart://login-callback/'));
            final error = resp.error;
            if (resp.error != null) {
                // TODO e.g. HTTP & API errors
                // TODO: throw a custom Http Error here
            }
            //_populate(data);
            notifyListeners();
        } catch (err) {
            // TODO: e.g. no internet connection
            print('login error');
            print(err);
        }
    }

    void _populate(Map<String, dynamic> data){
        if (data['idToken']==null){
            return;
        }
        _token = data['idToken'];
        _userId = data['localId'];
        _tokenExpiry = DateTime.now().add(
            Duration(seconds: int.parse(data['expiresIn']!),),
        );
        _refreshToken = data['refreshToken'];
    }
}
