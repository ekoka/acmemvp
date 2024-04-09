import './main.dart';

const home = SplashScreen();
final routes = {
    // Splash & Auth
    SplashScreen.route: (ctx)=>const SplashScreen(),
    RegistrationScreen.route: (ctx)=>const RegistrationScreen(),
    LoginScreen.route: (ctx)=>const LoginScreen(),
    AccountScreen.route: (ctx)=>const AccountScreen(),
    
    // Admin Screens
    AdminHomeScreen.route: (ctx)=>const AdminHomeScreen(),
    AdminClubsScreen.route: (ctx)=>const AdminClubsScreen(),
    AdminTeamsScreen.route: (ctx)=>const AdminTeamsScreen(),
    AdminCoachesScreen.route: (ctx)=>const AdminCoachesScreen(),
    AdminAthletesScreen.route: (ctx)=>const AdminAthletesScreen(),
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
    
    // Profile
    ProfileHomeScreen.route: (ctx)=>const ProfileHomeScreen(),
    ProfileEditScreen.route: (ctx)=>const ProfileEditScreen(),

    // Athlete
    AthleteHomeScreen.route: (ctx)=>const AthleteHomeScreen(),
    AthleteEditScreen.route: (ctx)=>const AthleteEditScreen(),
    AthleteViewScreen.route: (ctx)=>const AthleteViewScreen(),
            
    // Coach
    CoachHomeScreen.route: (ctx)=>const CoachHomeScreen(),
    CoachEditScreen.route: (ctx)=>const CoachEditScreen(),
    CoachViewScreen.route: (ctx)=>const CoachViewScreen(),
    
    // Team
    TeamRosterScreen.route: (ctx)=>const TeamRosterScreen(),
    TeamViewScreen.route: (ctx)=>const TeamViewScreen(),
};
