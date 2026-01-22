import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:live_score_app/ui/screens/add_new_match_screen.dart';
import 'package:live_score_app/ui/screens/home_screen.dart';
import 'package:live_score_app/ui/screens/otp_verification_screen.dart';
import 'package:live_score_app/ui/screens/sign_in_screen.dart';
import 'package:live_score_app/ui/screens/sign_up_email_screen.dart';
import 'package:live_score_app/ui/screens/sign_in_phone_screen.dart';

class LiveScoreApp extends StatelessWidget {
  const LiveScoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Live-Score',
      theme: ThemeData(
        colorSchemeSeed: Colors.teal,
        textTheme: TextTheme(
          titleLarge: TextStyle(
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
          titleMedium: TextStyle(
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
          bodyLarge: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w800,
            color: Colors.black87,
          ),
          bodyMedium: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          hintStyle: TextTheme.of(context).titleMedium,
          filled: true,
          fillColor: Colors.grey,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            fixedSize: Size.fromWidth(double.maxFinite),
            padding: EdgeInsets.symmetric(vertical: 15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
      routes: <String, WidgetBuilder>{
        SignInScreen.name: (_) => SignInScreen(),
        SignUpEmailScreen.name: (_) => SignUpEmailScreen(),
        OtpVerificationScreen.name: (context) {
          final verificationId =
              ModalRoute.of(context)?.settings.arguments as String?;
          return OtpVerificationScreen(verificationId: verificationId ?? '');
        },

        HomeScreen.name: (_) => HomeScreen(),
        AddNewMatchScreen.name: (_) => AddNewMatchScreen(),
        SignInPhoneScreen.name: (_) => SignInPhoneScreen(),
      },
      home: StreamBuilder(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, asyncSnapshot) {
          if (asyncSnapshot.data != null) {
            return HomeScreen();
          } else {
            return SignInScreen();
          }
        },
      ),
    );
  }
}
