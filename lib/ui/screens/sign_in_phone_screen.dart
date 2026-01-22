import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:live_score_app/ui/screens/otp_verification_screen.dart';
import 'package:live_score_app/ui/screens/sign_in_screen.dart';
import 'package:live_score_app/ui/widgets/snack_bar_message.dart';

class SignInPhoneScreen extends StatefulWidget {
  const SignInPhoneScreen({super.key});

  static String name = '/signUpPhoneScreen';

  @override
  State<SignInPhoneScreen> createState() => _SignInPhoneScreenState();
}

class _SignInPhoneScreenState extends State<SignInPhoneScreen> {
  TextEditingController _phoneController = TextEditingController();
  GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.teal,
        title: Text(
          'Live Score⚽',
          style: Theme.of(context).textTheme.titleLarge,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(14.0),
          child: Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              spacing: 20,
              children: [
                SizedBox(height: 50),
                Text(
                  'Join With Us',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 26,
                    color: Colors.black,
                  ),
                ),
                TextFormField(
                  controller: _phoneController,
                  decoration: InputDecoration(
                    hintText: 'Enter your phone number',
                  ),
                  validator: (value) {
                    if (value?.trim().isEmpty ?? true) {
                      return 'Enter Your Phone Number';
                    }
                    if (!value!.startsWith('+')) {
                      return 'Use country code like +880';
                    }
                    return null;
                  },
                ),

                FilledButton(
                  onPressed: _signInPhoneButton,
                  child: Text('Sign In'),
                ),
                SizedBox(height: 10),
                TextButton(
                  onPressed: _signInButton,
                  child: Text(
                    'Sign-In with email📧',
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 20,
                      color: Colors.blueAccent,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _signInButton() {
    Navigator.pushNamed(context, SignInScreen.name);
  }

  Future<void> _signInPhoneButton() async {
    if (_formKey.currentState!.validate()) {
      await FirebaseAuth.instance.verifyPhoneNumber(
        phoneNumber: _phoneController.text.trim(),
        verificationCompleted: (PhoneAuthCredential credential) async {
          await FirebaseAuth.instance.signInWithCredential(credential);
        },
        verificationFailed: (FirebaseAuthException e) {
          showSnackbarMessage(context, e.message.toString());
        },
        codeSent: (String verificationId, int? resendToken) {
          print("Verification ID received: $verificationId");
          Navigator.pushNamed(
            context,
            OtpVerificationScreen.name,
            arguments: verificationId,
          );
        },
        codeAutoRetrievalTimeout: (_) {},
      );
    }
  }
}
