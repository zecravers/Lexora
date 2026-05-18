import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'login_page.dart';

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: AppColors.background,

      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(

            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 40,
            ),

            child: Column(
              children: [

                const SizedBox(height: 40),

                // Badge
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),

                  decoration: BoxDecoration(
                    color:
                    AppColors.secondary
                        .withOpacity(0.12),

                    borderRadius:
                    BorderRadius.circular(999),
                  ),

                  child: Text(
                    "THE INTELLECTUAL SANCTUARY",

                    style: Theme.of(context)
                        .textTheme
                        .labelMedium
                        ?.copyWith(
                      color:
                      AppColors.secondary,
                    ),
                  ),
                ),

                const SizedBox(height: 32),

                // Title
                Text(
                  "Master English with",

                  textAlign: TextAlign.center,

                  style: Theme.of(context)
                      .textTheme
                      .headlineLarge,
                ),

                Text(
                  "Grace and Precision.",

                  textAlign: TextAlign.center,

                  style: Theme.of(context)
                      .textTheme
                      .headlineLarge
                      ?.copyWith(
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                const SizedBox(height: 24),

                // Subtitle
                SizedBox(
                  width: 500,

                  child: Text(
                    "An elegant way to master English. Experience a focused environment designed for the sophisticated learner.",

                    textAlign: TextAlign.center,

                    style: Theme.of(context)
                        .textTheme
                        .bodyLarge,
                  ),
                ),

                const SizedBox(height: 48),

                // Progress Card
                Container(
                  constraints: const BoxConstraints(
                    maxWidth: 500,
                  ),

                  padding: const EdgeInsets.all(28),

                  decoration: BoxDecoration(
                    color: Colors.white,

                    borderRadius:
                    BorderRadius.circular(24),

                    boxShadow: [
                      BoxShadow(
                        color:
                        AppColors.primary
                            .withOpacity(0.05),

                        blurRadius: 20,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),

                  child: Column(
                    children: [

                      Row(
                        mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,

                        children: [

                          Text(
                            "Preparing your study",

                            style: Theme.of(context)
                                .textTheme
                                .labelMedium,
                          ),

                          Text(
                            "65%",

                            style: Theme.of(context)
                                .textTheme
                                .labelMedium
                                ?.copyWith(
                              color:
                              AppColors.primary,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 16),

                      ClipRRect(
                        borderRadius:
                        BorderRadius.circular(999),

                        child:
                        LinearProgressIndicator(
                          value: 0.65,
                          minHeight: 6,

                          backgroundColor:
                          AppColors.secondary
                              .withOpacity(0.15),

                          valueColor:
                          const AlwaysStoppedAnimation(
                            AppColors.secondary,
                          ),
                        ),
                      ),

                      const SizedBox(height: 32),

                      SizedBox(
                        width: double.infinity,

                        child: ElevatedButton(

                          onPressed: () {

                            Navigator.push(
                              context,

                              MaterialPageRoute(
                                builder: (_) =>
                                const LoginPage(),
                              ),
                            );
                          },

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

                            elevation: 0,

                            shape:
                            RoundedRectangleBorder(
                              borderRadius:
                              BorderRadius.circular(
                                20,
                              ),
                            ),
                          ),

                          child: Text(
                            "BEGIN JOURNEY",

                            style: Theme.of(context)
                                .textTheme
                                .labelMedium
                                ?.copyWith(
                              color: Colors.white,
                              letterSpacing: 2,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 32),

                // Secondary Actions
                Row(
                  mainAxisAlignment:
                  MainAxisAlignment.center,

                  children: [

                    OutlinedButton(
                      onPressed: () {},

                      style:
                      OutlinedButton.styleFrom(
                        padding:
                        const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 18,
                        ),

                        side: BorderSide(
                          color:
                          AppColors.outline,
                        ),

                        shape:
                        RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(
                            14,
                          ),
                        ),
                      ),

                      child: Text(
                        "View Curriculum",

                        style: Theme.of(context)
                            .textTheme
                            .labelMedium,
                      ),
                    ),

                    const SizedBox(width: 20),

                    TextButton(
                      onPressed: () {

                        Navigator.push(
                          context,

                          MaterialPageRoute(
                            builder: (_) =>
                            const LoginPage(),
                          ),
                        );
                      },

                      child: Text(
                        "Sign In",

                        style: Theme.of(context)
                            .textTheme
                            .labelMedium
                            ?.copyWith(
                          color:
                          AppColors.textPrimary,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 120),

                // Quote
                Column(
                  children: [

                    Text(
                      "\"The limits of my language mean the limits of my world.\"",

                      textAlign: TextAlign.center,

                      style: Theme.of(context)
                          .textTheme
                          .bodyLarge
                          ?.copyWith(
                        fontStyle: FontStyle.italic,

                        color:
                        AppColors.textSecondary,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Text(
                      "— LUDWIG WITTGENSTEIN",

                      style: Theme.of(context)
                          .textTheme
                          .labelMedium
                          ?.copyWith(
                        color:
                        AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}