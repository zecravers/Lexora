import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../services/auth_service.dart';
import '../theme/app_colors.dart';
import 'main_navigation_page.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() =>
      _RegisterPageState();
}

class _RegisterPageState
    extends State<RegisterPage> {

  final nameController =
      TextEditingController();

  final usernameController =
      TextEditingController();

  final emailController =
      TextEditingController();

  final passwordController =
      TextEditingController();

  final confirmPasswordController =
      TextEditingController();

  final authService = AuthService();

  bool isLoading = false;

  Future<void> register() async {

    if (passwordController.text !=
        confirmPasswordController.text) {

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(
          content:
          Text("Password does not match."),
        ),
      );

      return;
    }

    try {

      setState(() {
        isLoading = true;
      });

      final credential =
      await authService.register(
        email: emailController.text.trim(),
        password:
        passwordController.text.trim(),
      );

      await credential.user!
          .updateDisplayName(
        nameController.text.trim(),
      );

      try {

        await FirebaseFirestore
            .instance
            .collection("users")
            .doc(
          credential.user!.uid,
        )
            .set({

          "username":
          usernameController.text.trim(),

          "xp": 0,

          "practiceScore": 0,
        });

      } catch (e) {

        print(
          "FIRESTORE ERROR: $e",
        );
      }

      if (!mounted) return;

      Navigator.pushReplacement(
        context,

        MaterialPageRoute(
          builder:
              (_) =>
          const MainNavigationPage(),
        ),
      );

    } catch (e) {

      ScaffoldMessenger.of(context)
          .showSnackBar(

        SnackBar(
          content: Text(
            e.toString(),
          ),
        ),
      );

    } finally {

      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor:
      AppColors.background,

      body: SafeArea(

        child: Center(

          child: SingleChildScrollView(

            padding:
            const EdgeInsets.all(24),

            child: ConstrainedBox(

              constraints:
              const BoxConstraints(
                maxWidth: 420,
              ),

              child: Container(

                padding:
                const EdgeInsets.all(32),

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius:
                  BorderRadius.circular(32),

                  boxShadow: [
                    BoxShadow(
                      color:
                      AppColors.primary
                          .withOpacity(0.05),

                      blurRadius: 24,
                    ),
                  ],
                ),

                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,

                  children: [

                    Text(
                      "Create Account",

                      style: Theme.of(context)
                          .textTheme
                          .headlineMedium,
                    ),

                    const SizedBox(height: 12),

                    Text(
                      "Begin your Lexora journey.",

                      style: Theme.of(context)
                          .textTheme
                          .bodyLarge
                          ?.copyWith(
                        color:
                        AppColors.textSecondary,
                      ),
                    ),

                    const SizedBox(height: 40),

                    TextField(
                      controller:
                      nameController,

                      decoration:
                      InputDecoration(
                        hintText: "Full Name",

                        filled: true,

                        fillColor:
                        AppColors.background,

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

                    TextField(
                      controller:
                      usernameController,

                      decoration:
                      InputDecoration(
                        hintText: "Username",

                        filled: true,

                        fillColor:
                        AppColors.background,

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

                    TextField(
                      controller:
                      emailController,

                      decoration:
                      InputDecoration(
                        hintText: "Email",

                        filled: true,

                        fillColor:
                        AppColors.background,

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

                    TextField(
                      controller:
                      passwordController,

                      obscureText: true,

                      decoration:
                      InputDecoration(
                        hintText: "Password",

                        filled: true,

                        fillColor:
                        AppColors.background,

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

                    TextField(
                      controller:
                      confirmPasswordController,

                      obscureText: true,

                      decoration:
                      InputDecoration(
                        hintText:
                        "Confirm Password",

                        filled: true,

                        fillColor:
                        AppColors.background,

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

                    const SizedBox(height: 32),

                    SizedBox(
                      width: double.infinity,

                      child: ElevatedButton(

                        onPressed:
                        isLoading
                            ? null
                            : register,

                        style:
                        ElevatedButton.styleFrom(
                          backgroundColor:
                          AppColors.primary,

                          foregroundColor:
                          Colors.white,

                          padding:
                          const EdgeInsets.symmetric(
                            vertical: 20,
                          ),

                          shape:
                          RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius.circular(
                              20,
                            ),
                          ),
                        ),

                        child:
                        isLoading
                            ? const SizedBox(
                          width: 24,
                          height: 24,

                          child:
                          CircularProgressIndicator(
                            color: Colors.white,
                          ),
                        )
                            : const Text(
                          "CREATE ACCOUNT",
                        ),
                      ),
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