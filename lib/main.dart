import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

//import './screens/main.dart';
import './screens/routes.dart' show routes, home;

// ...
const supabaseURL = ;
const supabaseKey = ;

void main() async {
    WidgetsFlutterBinding.ensureInitialized();
    await Supabase.initialize(
        url: supabaseURL,
        anonKey: supabaseKey,
        authCallbackUrlHostname: 'login-callback',
        debug: true,
    );
    runApp(const AcmeMvp());
}

class AcmeMvp extends StatelessWidget {
    
  const AcmeMvp({Key? key}) : super(key: key);

    final title = "ACMEMVP"; 
    
    // This widget is the root of your application.
  @override
  Widget build(BuildContext ctx) {
    return MaterialApp(
        title: title,
        theme: ThemeData(
            primarySwatch: Colors.blue,
        ),
        //initialRoute: SplashScreen.route,  // disable if setting `home` attribute
        home: home, 
        routes: routes,
    );
  }
}
