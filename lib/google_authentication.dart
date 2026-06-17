import 'package:flutter/material.dart';
import 'package:otp_authentication/provider/number_provider.dart';
import 'package:provider/provider.dart';

class GoogleAuthenticationScreen extends StatefulWidget {
  const GoogleAuthenticationScreen({super.key});

  @override
  State<GoogleAuthenticationScreen> createState() =>
      _GoogleAuthenticationScreenState();
}

class _GoogleAuthenticationScreenState
    extends State<GoogleAuthenticationScreen> {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<phoneAuthService>(context);
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(title: Center(child: Text('Google Authentication'))),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            GestureDetector(
              onTap: () async {
                await provider.googleSignin();
              },
              child: Center(
                child: Image.asset("assets/images/Google Icon.png"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
