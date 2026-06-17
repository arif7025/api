import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:otp_authentication/api/api_single.dart';
import 'package:otp_authentication/firebase_options.dart';

import 'package:otp_authentication/provider/number_provider.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => phoneAuthService())
        
        
        ],
      child: MaterialApp(
        title: 'otp varification',

        home:ApiSingle(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
