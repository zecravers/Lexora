import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() =>
      _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final TextEditingController
  nameController =
  TextEditingController();


  Future<void> updateName() async {

    final user =
        FirebaseAuth
            .instance
            .currentUser;

    if (user == null) return;

    await user.updateDisplayName(
      nameController.text,
    );

    setState(() {});
  }

  @override
  void initState() {

    super.initState();

  }
  int savedWords = 9;
  int insightCount = 12;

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

            final username =
                data?["username"] ?? "user";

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

                  
                  const SizedBox(height: 4),

                  Text(

                    "@$username",

                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(
                      color:
                      AppColors.textSecondary,
                    ),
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

                  const SizedBox(height: 32),

                    Container(

                      width: double.infinity,

                      padding:
                      const EdgeInsets.all(24),

                      decoration: BoxDecoration(

                        color: Colors.white,

                        borderRadius:
                        BorderRadius.circular(28),
                      ),

                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,

                        children: [

                          Text(

                            "Literary Identity",

                            style:
                            Theme.of(context)
                                .textTheme
                                .headlineSmall,
                          ),

                          const SizedBox(height: 18),

                          Text(

                            "Poetic Explorer",

                            style:
                            Theme.of(context)
                                .textTheme
                                .titleLarge
                                ?.copyWith(
                              color:
                              AppColors.primary,
                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 10),

                          Text(

                            "Drawn toward emotionally nuanced language, reflective expression, and poetic storytelling.",

                            style:
                            Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                              height: 1.7,
                              color:
                              AppColors.textSecondary,
                            ),
                          ),

                          const SizedBox(height: 28),

                          Row(

                            children: [

                              Expanded(

                                child: profileStat(

                                  title:
                                  "Saved Words",

                                  value:
                                  "$savedWords",
                                ),
                              ),

                              const SizedBox(width: 14),

                              Expanded(

                                child: profileStat(

                                  title:
                                  "Insights",

                                  value:
                                  "$insightCount",
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                  const SizedBox(height: 28),

                  SizedBox(

                    width: double.infinity,

                    child: ElevatedButton(

                      onPressed: () {

                        nameController.text =

                            FirebaseAuth
                                .instance
                                .currentUser
                                ?.displayName ??

                                "";

                        showDialog(

                          context: context,

                          builder: (_) {

                            return AlertDialog(

                              title:
                              const Text(
                                "Edit Profile",
                              ),

                              content: TextField(

                                controller:
                                nameController,

                                decoration:
                                const InputDecoration(

                                  hintText:
                                  "Enter display name",
                                ),
                              ),

                              actions: [

                                TextButton(

                                  onPressed: () {

                                    Navigator.pop(
                                      context,
                                    );
                                  },

                                  child:
                                  const Text(
                                    "Cancel",
                                  ),
                                ),

                                ElevatedButton(

                                  onPressed: () async {

                                    await updateName();

                                    Navigator.pop(
                                      context,
                                    );
                                  },

                                  child:
                                  const Text(
                                    "Save",
                                  ),
                                ),
                              ],
                            );
                          },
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
                          vertical: 18,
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
                      const Text(
                        "EDIT PROFILE",
                      ),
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
    Widget profileStat({

      required String title,

      required String value,
    }) {

      return Container(

        padding:
        const EdgeInsets.symmetric(
          vertical: 20,
        ),

        decoration: BoxDecoration(

          color:
          AppColors.surfaceContainer,

          borderRadius:
          BorderRadius.circular(20),
        ),

        child: Column(

          children: [

            Text(

              value,

              style: const TextStyle(

                fontSize: 22,

                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(title),
          ],
        ),
      );
    }
  }
