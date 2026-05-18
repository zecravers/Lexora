import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {

    final user =
    FirebaseAuth.instance.currentUser;

    return Scaffold(

      backgroundColor:
      AppColors.background,

      body: SafeArea(

        child: StreamBuilder(

          stream:
          FirebaseFirestore.instance

              .collection("users")

              .doc(user!.uid)

              .snapshots(),

          builder:
              (context, snapshot) {

            final data =
                snapshot.data?.data();

            final xp =
                data?["xp"] ?? 0;

            final practiceScore =
                data?["practiceScore"]
                ?? 0;

            return SingleChildScrollView(

              padding:
              const EdgeInsets.all(24),

              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.center,

                children: [

                  const SizedBox(height: 30),

                  CircleAvatar(

                    radius: 52,

                    backgroundColor:
                    AppColors.primary,

                    child: Text(

                      (user.displayName ??
                          "U")[0]
                          .toUpperCase(),

                      style: const TextStyle(
                        fontSize: 36,

                        color: Colors.white,

                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 22),

                  Text(

                    user.displayName ??
                        "User",

                    style: Theme.of(context)
                        .textTheme
                        .headlineMedium,
                  ),

                  const SizedBox(height: 8),

                  Text(

                    user.email ?? "",

                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(
                      color:
                      AppColors
                          .textSecondary,
                    ),
                  ),

                  const SizedBox(height: 40),

                  Row(
                    children: [

                      Expanded(
                        child: statCard(
                          context,

                          title: "XP",

                          value:
                          xp.toString(),

                          icon:
                          Icons.auto_awesome,
                        ),
                      ),

                      const SizedBox(width: 16),

                      Expanded(
                        child: statCard(
                          context,

                          title: "Quiz Score",

                          value:
                          practiceScore
                              .toString(),

                          icon:
                          Icons.quiz,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 18),

                  FutureBuilder(

                    future:
                    FirebaseFirestore.instance

                        .collection("users")

                        .doc(user.uid)

                        .collection("insights")

                        .get(),

                    builder:
                        (context, snapshot) {

                      int total = 0;

                      if (snapshot.hasData) {

                        total =
                            snapshot.data!
                                .docs
                                .length;
                      }

                      return Container(

                        width: double.infinity,

                        padding:
                        const EdgeInsets.all(
                          24,
                        ),

                        decoration:
                        BoxDecoration(
                          color: Colors.white,

                          borderRadius:
                          BorderRadius.circular(
                            24,
                          ),
                        ),

                        child: Row(

                          children: [

                            Container(

                              width: 58,
                              height: 58,

                              decoration:
                              BoxDecoration(
                                color:
                                AppColors
                                    .surfaceContainer,

                                borderRadius:
                                BorderRadius.circular(
                                  18,
                                ),
                              ),

                              child: const Icon(
                                Icons.bookmark,

                                color:
                                AppColors.primary,
                              ),
                            ),

                            const SizedBox(
                              width: 18,
                            ),

                            Column(
                              crossAxisAlignment:
                              CrossAxisAlignment
                                  .start,

                              children: [

                                Text(
                                  "Saved Insights",

                                  style:
                                  Theme.of(
                                    context,
                                  )
                                      .textTheme
                                      .headlineSmall,
                                ),

                                const SizedBox(
                                  height: 6,
                                ),

                                Text(
                                  "$total expressions saved",

                                  style:
                                  Theme.of(
                                    context,
                                  )
                                      .textTheme
                                      .bodyMedium,
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 40),

                  SizedBox(
                    width: double.infinity,

                    child: ElevatedButton(

                      onPressed: () async {

                        await FirebaseAuth
                            .instance
                            .signOut();
                      },

                      style:
                      ElevatedButton.styleFrom(

                        backgroundColor:
                        Colors.redAccent,

                        foregroundColor:
                        Colors.white,

                        padding:
                        const EdgeInsets.symmetric(
                          vertical: 18,
                        ),

                        shape:
                        RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(
                            20,
                          ),
                        ),
                      ),

                      child: const Text(
                        "LOG OUT",
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget statCard(
      BuildContext context, {

        required String title,

        required String value,

        required IconData icon,
      }) {

    return Container(

      padding:
      const EdgeInsets.all(22),

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius:
        BorderRadius.circular(24),
      ),

      child: Column(

        children: [

          Icon(
            icon,

            color:
            AppColors.primary,

            size: 28,
          ),

          const SizedBox(height: 16),

          Text(
            value,

            style: Theme.of(context)
                .textTheme
                .headlineMedium,
          ),

          const SizedBox(height: 8),

          Text(
            title,

            style: Theme.of(context)
                .textTheme
                .bodyMedium,
          ),
        ],
      ),
    );
  }
}