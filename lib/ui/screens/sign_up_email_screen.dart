import 'package:email_validator/email_validator.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:live_score_app/ui/screens/home_screen.dart';
import 'package:live_score_app/ui/screens/sign_in_screen.dart';
import 'package:live_score_app/ui/widgets/snack_bar_message.dart';

class SignUpEmailScreen extends StatefulWidget {
  const SignUpEmailScreen({super.key});

  static String name = '/signUpEmailScreen';

  @override
  State<SignUpEmailScreen> createState() => _SignUpEmailScreenState();
}

class _SignUpEmailScreenState extends State<SignUpEmailScreen> {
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
                  'Join With Us',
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

                FilledButton(onPressed: _signUpButton, child: Text('Sign Up')),
                SizedBox(height: 10),
                TextButton(
                  onPressed: _signInButton,
                  child: Text(
                    'Sign-In',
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

  Future<void> _signUpButton() async {
    if (_formKey.currentState!.validate()) {
      try {
        await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: _emailController.text.trim(),
          password: _passwordController.text,
        );
        showSnackbarMessage(context, 'Sign Up Successful');
        Navigator.pushNamed(context, SignInScreen.name);
      } on FirebaseAuthException catch (e) {
        showSnackbarMessage(context, e.message.toString());
      } catch (e) {
        showSnackbarMessage(context, e.toString());
      }
    }
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _emailController.dispose();
    _passwordController.dispose();
  }
}
