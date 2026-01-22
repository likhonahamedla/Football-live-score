import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:live_score_app/ui/screens/home_screen.dart';
import 'package:live_score_app/ui/widgets/snack_bar_message.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class OtpVerificationScreen extends StatefulWidget {
  OtpVerificationScreen({super.key, required this.verificationId});

  String verificationId;
  static String name = '/otpScreen';

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  TextEditingController _otpController = TextEditingController();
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
          padding: const EdgeInsets.all(12),
          child: Column(
            spacing: 10,
            children: [
              SizedBox(height: 40),
              Text(
                'A 6 digit verification code was sent to your phone number',
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 26,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 10),
              // ---------------------------------
              PinCodeTextField(
                controller: _otpController,
                appContext: context,
                pastedTextStyle: TextStyle(
                  color: Colors.green.shade600,
                  fontWeight: FontWeight.bold,
                ),
                length: 6,
                obscureText: false,

                blinkWhenObscuring: true,
                animationType: AnimationType.fade,
                pinTheme: PinTheme(
                  shape: PinCodeFieldShape.box,
                  borderRadius: BorderRadius.circular(5),
                  fieldHeight: 50,
                  fieldWidth: 40,
                  activeFillColor: Colors.white,
                ),
                cursorColor: Colors.black,
                animationDuration: const Duration(milliseconds: 300),
                enableActiveFill: true,

                keyboardType: TextInputType.number,
              ),

              // ---------------------------------
              SizedBox(height: 20),
              FilledButton(
                onPressed: _submitButton,
                child: Icon(Icons.arrow_forward_ios),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _submitButton() async {
    String otp = _otpController.text.trim();
    if (otp.isEmpty || otp.length < 6) {
      return showSnackbarMessage(context, 'Enter a valid 6 digit OTP');
    }

    if (widget.verificationId.isEmpty) {
      return showSnackbarMessage(
        context,
        'Invalid Verification ID. Please try again.',
      );
    }

    try {
      PhoneAuthCredential credential = PhoneAuthProvider.credential(
        verificationId: widget.verificationId,
        smsCode: otp,
      );

      await FirebaseAuth.instance.signInWithCredential(credential);

      if (mounted) {
        Navigator.pushNamedAndRemoveUntil(
          context,
          HomeScreen.name,
          (route) => false,
        );
      }
    } on FirebaseAuthException catch (e) {
      showSnackbarMessage(context, e.message ?? "Authentication failed");
    } catch (e) {
      showSnackbarMessage(context, "An unexpected error occurred");
    }
  }

  // Future<void> _submitButton() async {
  //   if (_otpController.text.trim().isEmpty) {
  //     return showSnackbarMessage(context, 'Enter your OTP');
  //   } else {
  //     PhoneAuthCredential credential = PhoneAuthProvider.credential(
  //       verificationId: widget.verificationId,
  //       smsCode: _otpController.text.trim(),
  //     );
  //     await FirebaseAuth.instance.signInWithCredential(credential);
  //     Navigator.pushNamedAndRemoveUntil(
  //       context,
  //       HomeScreen.name,
  //       (route) => false,
  //     );
  //   }
  // }
}
