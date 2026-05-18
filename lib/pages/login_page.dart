import 'package:flutter/material.dart';
import 'register_page.dart';
import '../services/auth_service.dart';
import '../theme/app_colors.dart';
import 'main_navigation_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() =>
      _LoginPageState();
}

class _LoginPageState
    extends State<LoginPage> {

  final emailController =
      TextEditingController();

  final passwordController =
      TextEditingController();

  final authService = AuthService();

  bool isLoading = false;

  Future<void> login() async {

    try {

      setState(() {
        isLoading = true;
      });

      await authService.login(
        email: emailController.text.trim(),
        password:
        passwordController.text.trim(),
      );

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
                      "Welcome Back",

                      style: Theme.of(context)
                          .textTheme
                          .headlineMedium,
                    ),

                    const SizedBox(height: 12),

                    Text(
                      "Continue your language journey.",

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

                    const SizedBox(height: 32),

                    SizedBox(
                      width: double.infinity,

                      child: ElevatedButton(

                        onPressed:
                        isLoading
                            ? null
                            : login,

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
                          "SIGN IN",
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    Center(
                      child: TextButton(

                        onPressed: () {

                          Navigator.push(
                            context,

                            MaterialPageRoute(
                              builder:
                                  (_) =>
                              const RegisterPage(),
                            ),
                          );
                        },

                        child: Text(
                          "Create a new account",

                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(
                            color:
                            AppColors.primary,
                          ),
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