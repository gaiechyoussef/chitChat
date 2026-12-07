import 'package:chitchat_app/widgets/CustomTextField.dart';
import 'package:chitchat_app/widgets/myButton.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Registerscreen extends StatefulWidget {
  const Registerscreen({super.key});

  @override
  State<Registerscreen> createState() => _RegisterscreenState();
}

class _RegisterscreenState extends State<Registerscreen> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  String email = '';
  String password = '';
  String confirmPassword = '';
  DateTime? dateOfBirth;

  Future<void> _register() async {
    if (password != confirmPassword) {
      _showMessage('Passwords do not match');
      return;
    }

    if (dateOfBirth == null) {
      _showMessage('Please select your date of birth');
      return;
    }

    try {
      final user = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (!mounted) return;

      if (user.user != null) {
        Navigator.pushNamed(context, 'chatScreen');
      }
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message ?? 'Registration failed')),
      );
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _selectDateOfBirth() async {
    final today = DateTime.now();
    final selectedDate = await showDatePicker(
      context: context,
      initialDate:
          dateOfBirth ?? DateTime(today.year - 18, today.month, today.day),
      firstDate: DateTime(1900),
      lastDate: today,
    );

    if (selectedDate != null) {
      setState(() {
        dateOfBirth = selectedDate;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFEAF2FF), Color(0xFFF8F7FF), Color(0xFFFFFFFF)],
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 28,
                  vertical: 24,
                ),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: Center(
                    child: Container(
                      constraints: const BoxConstraints(maxWidth: 500),
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.85),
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
                      child: Stack(
                        children: [
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Image.asset('images/chitchat.png', height: 150),
                              const SizedBox(height: 8),
                              const Text(
                                'Create account',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFF1F2A44),
                                ),
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                'Join the community and start chatting',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 15,
                                  color: Color(0xFF6F7C94),
                                  height: 1.5,
                                ),
                              ),
                              const SizedBox(height: 20),
                              CustomTextField(
                                keyboardType: TextInputType.emailAddress,
                                decoration: const InputDecoration(
                                  hintText: 'Enter your email',
                                ),
                                onChanged: (value) {
                                  email = value;
                                },
                              ),
                              CustomTextField(
                                obscureText: true,
                                decoration: const InputDecoration(
                                  hintText: 'Enter your password',
                                ),
                                onChanged: (value) {
                                  password = value;
                                },
                              ),
                              CustomTextField(
                                obscureText: true,
                                decoration: const InputDecoration(
                                  hintText: 'Confirm your password',
                                ),
                                onChanged: (value) {
                                  confirmPassword = value;
                                },
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8),
                                child: InkWell(
                                  onTap: _selectDateOfBirth,
                                  borderRadius: BorderRadius.circular(32),
                                  child: InputDecorator(
                                    decoration: const InputDecoration(
                                      hintText: 'Date of birth',
                                      prefixIcon: Icon(Icons.calendar_today),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.all(
                                          Radius.circular(32),
                                        ),
                                      ),
                                      enabledBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          color: Colors.blueAccent,
                                        ),
                                        borderRadius: BorderRadius.all(
                                          Radius.circular(32),
                                        ),
                                      ),
                                    ),
                                    child: Text(
                                      dateOfBirth == null
                                          ? 'Select your date of birth'
                                          : MaterialLocalizations.of(context)
                                                .formatMediumDate(dateOfBirth!),
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: dateOfBirth == null
                                            ? Theme.of(context).hintColor
                                            : null,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 8),
                              MyButton(
                                color: const Color(0xFFFFA94D),
                                onPressed: _register,
                                title: 'Register',
                              ),
                              Center(
                                child: Image.asset(
                                  'images/gmail.png',
                                  height: 48,
                                  width: 48,
                                  semanticLabel: 'Gmail',
                                ),
                              ),
                            ],
                          ),
                          Positioned(
                            top: 0,
                            right: 0,
                            child: IconButton(
                              onPressed: () {
                                Navigator.pushNamedAndRemoveUntil(
                                  context,
                                  'welcomeScreen',
                                  (route) => false,
                                );
                              },
                              icon: const Icon(Icons.close_rounded),
                              color: const Color(0xFF1F2A44),
                              tooltip: 'Close',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
