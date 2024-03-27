import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import './screens/main.dart';
import './models/main.dart';

// ...
const supabaseURL = "https://yscubqrmhoybtgkdmvmk.supabase.co";
const supabaseKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InlzY3VicXJtaG95YnRna2Rtdm1rIiwicm9sZSI6ImFub24iLCJpYXQiOjE2NTU2NTY1NzYsImV4cCI6MTk3MTIzMjU3Nn0.I9snMXN6G69AHfD8_61zjFwgVi6AvZuShh0A7iC-2VM';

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
    return MultiProvider (
        providers: [
            ChangeNotifierProvider(create:(_) => Teams()),
            //ChangeNotifierProvider(create:(_) => Auth()),
            //ChangeNotifierProxyProvider<Auth, Teams>(
            //    create: (ctx) => Teams(),
            //    update: (ctx, auth, old) {
            //        old!.auth = auth;
            //        return old;
            //    },
            //),
            //ChangeNotifierProxyProvider<Auth, Teams>(
            //    create: (ctx) => Teams(),
            //    update: (ctx, auth, old) {
            //        old!.auth = auth;
            //        return old;
            //    },
            //),
            //ChangeNotifierProxyProvider<Auth, Users>(
            //    create: (ctx) => Users(),
            //    update: (ctx, auth, old) {
            //        old!.auth = auth;
            //        return old;
            //    },
            //),
            //ChangeNotifierProxyProvider<Auth, CurrentUser>(
            //    create: (ctx) => CurrentUser(),
            //    update: (ctx, auth, cu) => cu!..update(auth),
            //),
        ],
        child: MaterialApp(
            title: title,
            theme: ThemeData(
                primarySwatch: Colors.blue,
            ),
            home: const SplashScreen(), 
            //initialRoute: SplashScreen.route,
            routes:  {
                SplashScreen.route: (ctx)=>const SplashScreen(),
                RegistrationScreen.route: (ctx)=>const RegistrationScreen(),
                LoginScreen.route: (ctx)=>const LoginScreen(),
                AccountScreen.route: (ctx)=>const AccountScreen(),
                
                // ---
                
                // Admin
                AdminHomeScreen.route: (ctx)=>const AdminHomeScreen(),
                AdminClubsScreen.route: (ctx)=>const AdminClubsScreen(),
                AdminTeamsScreen.route: (ctx)=>const AdminTeamsScreen(),
                AdminCoachesScreen.route: (ctx)=>const AdminCoachesScreen(),
                // Admin Edit
                AdminEditClubScreen.route: (ctx)=>const AdminEditClubScreen(),
                AdminEditTeamScreen.route: (ctx)=>const AdminEditTeamScreen(),
                AdminEditCoachScreen.route: (ctx)=>const AdminEditCoachScreen(),
                AdminEditAthleteScreen.route: (ctx)=>const AdminEditAthleteScreen(),
                // Admin Add
                AdminAddClubScreen.route: (ctx)=>const AdminAddClubScreen(),
                AdminAddTeamScreen.route: (ctx)=>const AdminAddTeamScreen(),
                AdminAddCoachScreen.route: (ctx)=>const AdminAddCoachScreen(),
                AdminAddAthleteScreen.route: (ctx)=>const AdminAddAthleteScreen(),
                
                // ---
            },
        ),
    );
  }
}
