import 'package:email_validator/email_validator.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:live_score_app/ui/screens/home_screen.dart';
import 'package:live_score_app/ui/screens/sign_in_phone_screen.dart';
import 'package:live_score_app/ui/screens/sign_up_email_screen.dart';
import 'package:live_score_app/ui/widgets/snack_bar_message.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});
  static String name = '/signInScreen';

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  TextEditingController _emailController = TextEditingController();
  TextEditingController _passwordController = TextEditingController();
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
                  'Sign In First',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 26,
                    color: Colors.black,
                  ),
                ),
                TextFormField(
                  controller: _emailController,
                  decoration: InputDecoration(hintText: 'Enter your Email'),
                  validator: (value) {
                    if (value?.trim().isEmpty ?? true) {
                      return 'Enter Your Email';
                    }
                    if (EmailValidator.validate(value!) == false) {
                      return 'Enter a Valid Email';
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: _passwordController,
                  decoration: InputDecoration(hintText: 'Enter your Password'),
                  validator: (value) {
                    if (value?.isEmpty ?? true) {
                      return 'Enter Your Password';
                    }
                    if (value!.length < 6) {
                      return 'Enter a password more than 6 letters';
                    }
                    return null;
                  },
                ),

                FilledButton(onPressed: _signInButton, child: Text('Sign In')),
                SizedBox(height: 10),
                TextButton(
                  onPressed: _signInPhoneButton,
                  child: Text(
                    'Sign-In with Phone Number📱',
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 20,
                      color: Colors.blueAccent,
                    ),
                  ),
                ),
                SizedBox(height: 10),
                TextButton(
                  onPressed: _signUpButton,
                  child: Text(
                    'Sign-Up',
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

  void _signUpButton() {
    Navigator.pushNamed(context, SignUpEmailScreen.name);
  }

  void _signInPhoneButton() {
    Navigator.pushNamed(context, SignInPhoneScreen.name);
  }

  Future<void> _signInButton() async {
    if (_formKey.currentState!.validate()) {
      try {
        await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: _emailController.text.trim(),
          password: _passwordController.text,
        );
        showSnackbarMessage(context, 'Sign In Successful');
        Navigator.pushNamed(context, HomeScreen.name);
      } on FirebaseAuthException catch (e) {
        showSnackbarMessage(context, e.message.toString());
      } catch (e) {
        showSnackbarMessage(context, e.toString());
      }
    }
  }
}
