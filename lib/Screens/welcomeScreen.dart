import 'package:chitchat_app/widgets/myButton.dart';
import 'package:flutter/material.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFEAF2FF), Color(0xFFF8F7FF), Color(0xFFFFFFFF)],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: const Color(0xD9FFFFFF),
                  borderRadius: BorderRadius.circular(32),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x1F5B8DEF),
                      blurRadius: 25,
                      spreadRadius: 2,
                      offset: Offset(0, 12),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset('images/chitchat.png', height: 180),
                    const SizedBox(height: 18),
                    const Text(
                      'Welcome to ChitChat',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF1F2A44),
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Connect with your friends and stay close anytime.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 15,
                        color: Color(0xFF6F7C94),
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 28),
                    MyButton(
                      color: const Color(0xFF5B8DEF),
                      onPressed: () {
                        Navigator.pushNamed(context, 'signInScreen');
                      },
                      title: 'Log In',
                    ),
                    MyButton(
                      color: const Color(0xFFFFA94D),
                      onPressed: () {
                        Navigator.pushNamed(context, 'registerScreen');
                      },
                      title: 'Register',
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
