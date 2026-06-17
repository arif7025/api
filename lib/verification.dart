import 'package:flutter/material.dart';
import 'package:otp_authentication/home.dart';
import 'package:otp_authentication/provider/number_provider.dart';
import 'package:pinput/pinput.dart';
import 'package:provider/provider.dart';

class VerificationSceen extends StatefulWidget {
  final String phonenumber;
  const VerificationSceen({super.key, required this.phonenumber});

  @override
  State<VerificationSceen> createState() => _VerificationSceenState();
}

class _VerificationSceenState extends State<VerificationSceen> {
  TextEditingController otpcontroller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<phoneAuthService>(context);
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "otp send to ${widget.phonenumber}",
            style: TextStyle(fontSize: 18),
          ),
          SizedBox(height: 30,),
          Center(
            child: Pinput(
              controller: otpcontroller,
              length: 6,
              onCompleted: (value) {},
              defaultPinTheme: PinTheme(
                width: 50,
                height: 50,
                textStyle: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey, width: 1.5),
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
          SizedBox(height: 30),

          ElevatedButton(
            onPressed: () {
              provider.verifyOtp(otpcontroller.text.trim());
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Home()),
              );
            },
            child: Text("verify Otp"),
          ),
        ],
      ),
    );
  }
}
