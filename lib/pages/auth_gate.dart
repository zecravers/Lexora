import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../pages/landing_page.dart';
import '../pages/main_navigation_page.dart';



class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {

    return StreamBuilder<User?>(

      stream:
      FirebaseAuth.instance
          .authStateChanges(),

      builder: (context, snapshot) {

        // LOADING
        if (snapshot.connectionState ==
            ConnectionState.waiting) {

          return const Scaffold(
            body: Center(
              child:
              CircularProgressIndicator(),
            ),
          );
        }

        // LOGGED IN
        if (snapshot.data != null) {
          return const MainNavigationPage();
        }

        // NOT LOGGED IN
        return const LandingPage();
      },
    );
  }
}