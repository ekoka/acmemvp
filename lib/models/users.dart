import 'package:flutter/widgets.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
    
import 'package:acmemvp/models/main.dart' show Auth;
import './services.dart' show APIKeys;


class Users with ChangeNotifier {
    
    static const usersUrl = 'https://acme-mvp-default-rtdb.firebaseio.com/acmemvp/users';
    //static const adminsUrl = 'https://acme-mvp-default-rtdb.firebaseio.com/acmemvp/admins';
    
    Auth? _auth;
    List<Users> items = []; 

    Users([this._auth]);

    Users.fromObj(Users obj, [this._auth]){
        items = obj.items;
    }

    Auth? get auth {
        return _auth;
    }

    set auth(Auth? value) {
        _auth = value;
    }

    static Future<User?> getUser(String userId, String token) async {
        final userUrl = Users.userUri(userId, token);
        try{
            var resp = await http.get(userUrl);
            final data = jsonDecode(resp.body);
            if (resp.statusCode >=400 || data['error'] != null) {
                // TODO e.g. HTTP & API errors
                // TODO: throw a custom Http Error here
                return null;
            }
            return User(userId)..fromMap(data);
        } catch (err) {
            print(err);
        }
        return null;
    }

    static Uri userUri(String userId, String token){
        return Uri.parse('${usersUrl}/${userId}.json').replace(queryParameters:{"auth": token});
    }

    Future<void> saveUser(User user) async{
        final token = auth?.token;
        if (token == null) {
            return;
        }
        await Users.save(user, token);
        notifyListeners();
    }
    
    static Future<void> save(User user, String token) async{
        final uid = user.userId;
        try{
            if (uid==null) {
                return;
                //final url = Uri.parse("${usersUrl}.json").replace(queryParameters:{"auth": token});
                //final resp = await http.post(url, body:user.toJson);
            } 
            final url = Users.userUri(uid, token);
            final resp = await http.patch(url, body:user.toJson);
        } catch(err) {
            print(err);
        }
    }

    //static Future<User?> getCurrentUser(Auth auth) async {
    //    if (auth.userId == null || auth.token == null) {
    //        return null;
    //    }
    //    return Users.getUser(auth.userId, auth.token);
    //}
}

// TODO: make this a factory and manager instead

class UserRole {
    static const coach = 'coach';
    static const parent = 'parent';
    static const athlete = 'athlete';
    static const admin = 'admin';

    static final roles = [coach, parent, athlete, admin];
    static final default_role = athlete;
}

class User { 
    String? _userId;
    String? firstname;
    String? lastname;
    String? phone;
    String? contact_email;
    bool? admin = false;

    String? get userId {
        return _userId;
    }

    set userId(String? value) {
        _userId = value;
    }
    
    User([this._userId=""]);

    
    void fromMap(Map<String, dynamic> data) {
        firstname = data['firstname'];
        lastname = data['lastname'];
        phone = data['phone'];
        contact_email = data['contact_email'];
        print(data);
        if (data['admin']) {
            admin = true;
        }
    }

    void populate({firstname, lastname, phone, contact_email}){
        this.firstname = firstname;
        this.lastname = lastname;
        this.phone = phone;
        this.contact_email = contact_email;
    }
    
    String get toJson {
        return json.encode({
            'firstname': firstname,
            'lastname': lastname,
            'phone': phone,
            'contact_email': contact_email,
        });
    }
}

class CurrentUser extends ChangeNotifier {
    Auth? _auth;
    User? _user;

    Auth? get auth {
        return _auth;
    }

    bool get authenticated {
        final rv = _auth?.authenticated;
        return rv==null ? false: rv;
    }

    User? get user {
        return _user;
    }

    String get userId {
        final rv = _user?.userId;
        return rv==null ? '' : rv; 
    }

    // current user may have changed (auth event)
    void update(Auth value) {
        final uid = value.userId;
        final token = value.token;
        
        if (uid == null || token == null){
            return;
        }
        
        if (userId == uid) {
            return;
        }
        
        _auth = value;
        
        
        // old user is different from new user
        Users.getUser(uid, token).then((u) {
            _user = u;
            notifyListeners();
        });
    }
}
