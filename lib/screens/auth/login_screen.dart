import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../navigation/main_navigation_screen.dart';
import '../../controllers/auth_controller.dart';
import '../../core/session.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() =>
      _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  final usernameController =
  TextEditingController();

  final passwordController =
  TextEditingController();

  final AuthController authController =
  AuthController();

  bool obscurePassword = true;
  bool isLoading = false;

  Future<void> login() async {

    setState(() {
      isLoading = true;
    });

    final result = await authController.login(
      username: usernameController.text.trim(),
      password: passwordController.text.trim(),
    );

    if(!mounted) return;

    setState(() {
      isLoading = false;
    });

    if(result == 'success') {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) =>
          const MainNavigationScreen(),
        ),
      );

    } else {

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(result),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    final colorScheme =
        Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor:
      const Color(0xFFF8F9FD),

      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 20,
            ),

            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.stretch,
              children: [

                const SizedBox(height: 20),

                /// LOGO
                Center(
                  child: Container(
                    width: 110,
                    height: 110,

                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [
                          colorScheme.primary,
                          const Color(0xFF7C82FF),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),

                      boxShadow: [
                        BoxShadow(
                          color: colorScheme.primary
                              .withOpacity(0.30),
                          blurRadius: 24,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),

                    child: const Icon(
                      LucideIcons.bookOpen,
                      color: Colors.white,
                      size: 52,
                    ),
                  ),
                ),

                const SizedBox(height: 36),

                /// TITLE
                Text(
                  'Perpustakaan Yasmin',
                  textAlign: TextAlign.center,

                  style: Theme.of(context)
                      .textTheme
                      .headlineMedium
                      ?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1F2041),
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  'Masuk untuk mengelola sistem perpustakaan\nMutiara Insan Nusantara',
                  textAlign: TextAlign.center,

                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 16,
                    height: 1.5,
                  ),
                ),

                const SizedBox(height: 42),

                /// LOGIN CARD
                Container(
                  padding: const EdgeInsets.all(24),

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius:
                    BorderRadius.circular(30),

                    boxShadow: [
                      BoxShadow(
                        color: Colors.black
                            .withOpacity(0.04),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),

                  child: Column(
                    children: [

                      /// USERNAME
                      TextField(
                        controller:
                        usernameController,

                        decoration: InputDecoration(
                          labelText: 'Username',

                          prefixIcon: const Icon(
                            LucideIcons.user,
                          ),

                          filled: true,
                          fillColor:
                          const Color(0xFFF5F7FB),

                          border:
                          OutlineInputBorder(
                            borderRadius:
                            BorderRadius.circular(
                              18,
                            ),
                            borderSide:
                            BorderSide.none,
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      /// PASSWORD
                      TextField(
                        controller:
                        passwordController,

                        obscureText:
                        obscurePassword,

                        decoration: InputDecoration(
                          labelText: 'Password',

                          prefixIcon: const Icon(
                            LucideIcons.lock,
                          ),

                          suffixIcon: IconButton(
                            icon: Icon(
                              obscurePassword
                                  ? LucideIcons.eye
                                  : LucideIcons.eyeOff,
                            ),

                            onPressed: () {
                              setState(() {
                                obscurePassword =
                                !obscurePassword;
                              });
                            },
                          ),

                          filled: true,
                          fillColor:
                          const Color(0xFFF5F7FB),

                          border:
                          OutlineInputBorder(
                            borderRadius:
                            BorderRadius.circular(
                              18,
                            ),
                            borderSide:
                            BorderSide.none,
                          ),
                        ),
                      ),

                      const SizedBox(height: 30),

                      /// LOGIN BUTTON
                      SizedBox(
                        width: double.infinity,
                        height: 58,

                        child: FilledButton(
                          onPressed:
                          isLoading
                              ? null
                              : login,

                          style:
                          FilledButton.styleFrom(
                            backgroundColor:
                            const Color(
                              0xFF5A5CE5,
                            ),

                            shape:
                            RoundedRectangleBorder(
                              borderRadius:
                              BorderRadius.circular(
                                18,
                              ),
                            ),
                          ),

                          child:
                          isLoading
                              ? const SizedBox(
                            width: 22,
                            height: 22,

                            child:
                            CircularProgressIndicator(
                              strokeWidth: 2,
                              color:
                              Colors.white,
                            ),
                          )
                              : Row(
                            mainAxisAlignment:
                            MainAxisAlignment
                                .center,

                            children: [

                              const Icon(
                                LucideIcons
                                    .logIn,
                                size: 20,
                              ),

                              const SizedBox(
                                width: 10,
                              ),

                              const Text(
                                'Masuk',
                                style:
                                TextStyle(
                                  fontSize:
                                  16,
                                  fontWeight:
                                  FontWeight
                                      .bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                /// FOOTER
                Text(
                  '© 2026 Yayasan Mutiara Insan Nusantara.\nAll rights reserved.',
                  textAlign: TextAlign.center,

                  style: TextStyle(
                    color: Colors.grey.shade500,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}