import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';

class phoneAuthService extends ChangeNotifier {
  final FirebaseAuth auth = FirebaseAuth.instance;
  String? _verificationId;

  Future<void> sendOtp(String phonenumber) async {
    await auth.verifyPhoneNumber(
      phoneNumber: phonenumber,
      verificationCompleted: (PhoneAuthCredential Credential) async {
        await auth.signInWithCredential(Credential);
        log('SUCCESS FULL');
      },
      verificationFailed: (FirebaseAuthException error) {
        print('Verification failed $error');
      },
      codeSent: (String verificationId, int? resentTocken) {
        _verificationId = verificationId;
        log('otp sended');
      },
      codeAutoRetrievalTimeout: (String verificationId) {
        _verificationId = verificationId;
        log("auto retreval timeout");
      },
    );
    notifyListeners();
  }

  Future<User?> verifyOtp(String smscode) async {
    if (_verificationId == null) {
      log('verification id null plese verify phone number');
      return null;
    }
    try {
      final credential = PhoneAuthProvider.credential(
        verificationId: _verificationId!,
        smsCode: smscode,
      );
      final userCredential = await auth.signInWithCredential(credential);
      log('success fully logined');
      return userCredential.user;
    } catch (e) {
      log('in valied otp  $e');
    }
    notifyListeners();
    return null;
  }

  ////GOOGLE AUTH
  Future<void> googleSignin() async {
    try {
      if (kIsWeb) {
        GoogleAuthProvider provider = GoogleAuthProvider();

        await FirebaseAuth.instance.signInWithPopup(provider);
      } else {
        final GoogleSignIn googleSignIn = GoogleSignIn();

        final GoogleSignInAccount? googleUser = await googleSignIn.signIn();

        if (googleUser == null) {
          return; // User cancelled login
        }

        final GoogleSignInAuthentication googleAuth =
            await googleUser.authentication;

        final credential = GoogleAuthProvider.credential(
          accessToken: googleAuth.accessToken,
          idToken: googleAuth.idToken,
        );

        await FirebaseAuth.instance.signInWithCredential(credential);
      }

      notifyListeners();
    } catch (e) {
      print("Google Sign-In Error: $e");
    }
  }
}
