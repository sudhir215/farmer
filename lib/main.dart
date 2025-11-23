import 'package:flutter/material.dart';
import 'package:agronursery/screens/common/role_selection_screen.dart';
import 'package:agronursery/screens/farmaer/farmer_home_screen.dart';
import 'package:agronursery/screens/nursery/nursery_dashboard_screen.dart';
import 'package:agronursery/theme/app_theme.dart';
import 'package:agronursery/screens/common/splash_screen.dart';
import 'package:agronursery/screens/nursery/nursery_login_screen.dart';
import 'package:agronursery/screens/farmaer/farmer_login_screen.dart';
import 'package:agronursery/screens/farmaer/profile_screen.dart';
import 'package:agronursery/screens/nursery/regiatration_page.dart';
import 'package:agronursery/screens/nursery/nursery_dashboard_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AgroNursery',
      theme: AppTheme.theme(),
      debugShowCheckedModeBanner: false,
      initialRoute: '/splash',
      routes: {
        '/': (context) => const RoleSelectionScreen(),
        '/splash': (context) => const SplashScreen(),
        '/farmer': (context) => const FarmerHomeScreen(),
        '/farmer-login': (context) => const FarmerLoginScreen(),
        '/nursery': (context) => const NurseryOwnerScreen(),
        '/nursery-login': (context) => const NurseryLoginScreen(),
        '/nursery-register': (context) => const NurseryRegisterPage(),
        '/profile': (context) => const ProfileScreen(),
        '/nd': (context) => const NurseryOwnerScreen (),
      },
    );
  }
}
