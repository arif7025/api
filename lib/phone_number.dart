import 'package:flutter/material.dart';
import 'package:otp_authentication/provider/number_provider.dart';
import 'package:otp_authentication/verification.dart';
import 'package:provider/provider.dart';

class PhoneNumber extends StatefulWidget {
  const PhoneNumber({super.key});

  @override
  State<PhoneNumber> createState() => _PhoneNumberState();
}

class _PhoneNumberState extends State<PhoneNumber> {
  TextEditingController phonecontroller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<phoneAuthService>(
        builder: (context, provider, child) => Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextFormField(
                keyboardType: TextInputType.number,
                controller: phonecontroller,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  filled: true,
                  hintText: "Phone Number",
                  fillColor: Colors.greenAccent,
                ),
              ),
              SizedBox(height: 30),
              ElevatedButton(
                onPressed: () async {
                  String phonenumber = '+91${phonecontroller.text.trim()}';
                  await provider.sendOtp(phonenumber);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          VerificationSceen(phonenumber: phonenumber),
                    ),
                  );
                },
                child: Text("get otp"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
