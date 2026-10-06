import 'package:chitchat_app/Screens/chatScreen.dart';
import 'package:chitchat_app/Screens/registerScreen.dart';
import 'package:chitchat_app/Screens/signInScreen.dart';
import 'package:flutter/material.dart';

import 'Screens/welcomeScreen.dart';

import 'package:firebase_core/firebase_core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',

      home: const Chatscreen(),
      routes: {
        'welcomeScreen': (context) => const WelcomeScreen(),
        'registerScreen': (context) => const Registerscreen(),
        'chatScreen': (context) => const Chatscreen(),
        'signInScreen': (context) => const Signinscreen(),
      },
    );
  }
}
