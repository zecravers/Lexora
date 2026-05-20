import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../services/firestore_service.dart';
import '../theme/app_colors.dart';

class LibraryPage extends StatefulWidget {
  const LibraryPage({super.key});

  @override
  State<LibraryPage> createState() =>
      _LibraryPageState();
}

class _LibraryPageState
    extends State<LibraryPage> {

  final firestoreService =
      FirestoreService();

  int xp = 0;
  int savedCount = 0;
  int quizScore = 0;

  String searchQuery = "";

  @override
  void initState() {

    super.initState();

    loadStats();
  }

  Future<void> loadStats() async {

    final user =
        FirebaseAuth
            .instance
            .currentUser;

    if (user == null) return;

    final userDoc =

        await FirebaseFirestore
            .instance
            .collection("users")
            .doc(user.uid)
            .get();

    if (!userDoc.exists) return;

    final insights =
        await FirebaseFirestore
            .instance
            .collection("users")
            .doc(user.uid)
            .collection("insights")
            .get();

    final savedVocabulary =

        await FirebaseFirestore
            .instance
            .collection("users")
            .doc(user.uid)
            .collection(
          "savedVocabulary",
        )
            .get();

    setState(() {

      xp =
          userDoc.data()?["xp"] ?? 0;

      quizScore =
          userDoc.data()?["practiceScore"] ?? 0;

      savedCount =

          insights.docs.length +

          savedVocabulary.docs.length;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
      AppColors.background,

      body: SafeArea(

        child: Padding(

          padding:
          const EdgeInsets.all(24),

          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,

            children: [

              const SizedBox(height: 12),

              Text(

                "Welcome back ✨",

                style: Theme.of(context)
                    .textTheme
                    .bodyLarge
                    ?.copyWith(
                  color:
                  AppColors.textSecondary,
                ),
              ),

              const SizedBox(height: 10),

              Text(

                FirebaseAuth
                    .instance
                    .currentUser
                    ?.displayName ??

                    "Explorer",

                style: Theme.of(context)
                    .textTheme
                    .headlineMedium,
              ),

              const SizedBox(height: 10),

              Text(

                "Continue building your English expression archive.",

                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(
                  color:
                  AppColors.textSecondary,
                ),
              ),

              const SizedBox(height: 28),

              Row(

                children: [

                  Expanded(
                    child: quickStat(

                      title: "XP",

                      value: xp.toString(),

                      icon:
                      Icons.auto_awesome,
                    ),
                  ),

                  const SizedBox(width: 14),

                  Expanded(
                    child: quickStat(

                      title: "Saved",

                      value: savedCount.toString(),

                      icon:
                      Icons.bookmark,
                    ),
                  ),

                  const SizedBox(width: 14),

                  Expanded(
                    child: quickStat(

                      title: "Quiz",

                      value: quizScore.toString(),

                      icon:
                      Icons.quiz,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 32),

              Container(

                padding:
                const EdgeInsets.symmetric(
                  horizontal: 20,
                ),

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius:
                  BorderRadius.circular(20),
                ),

                child: TextField(

                  onChanged: (value) {

                    setState(() {

                      searchQuery =
                          value.toLowerCase();
                    });
                  },

                  decoration:
                  const InputDecoration(

                    hintText:
                    "Search expressions...",

                    border:
                    InputBorder.none,

                    icon:
                    Icon(Icons.search),
                  ),
                ),
              ),

              const SizedBox(height: 28),

              Expanded(

                child: RefreshIndicator(

                  color:
                  AppColors.primary,

                  onRefresh: () async {

                    await loadStats();
                  },

                  child: StreamBuilder(

                    stream:
                    FirebaseFirestore.instance

                        .collection("users")

                        .doc(
                        FirebaseAuth
                            .instance
                            .currentUser!
                            .uid
                    )

                        .collection("insights")

                        .orderBy(
                      "createdAt",
                      descending: true,
                    )

                        .snapshots(),

                    builder:
                        (context, snapshot) {

                      if (!snapshot.hasData) {

                        return const Center(
                          child:
                          CircularProgressIndicator(),
                        );
                      }

                      final docs =
                      snapshot.data!.docs;

                      final filteredDocs =
                      docs.where((doc) {

                        final data =
                        doc.data();

                        final input =
                        (data["input"] ?? "")
                            .toString()
                            .toLowerCase();

                        return input.contains(
                          searchQuery,
                        );

                      }).toList();

                      if (filteredDocs.isEmpty) {

                        return Center(

                          child: Text(

                            "No saved expressions found.",

                            style: Theme.of(context)
                                .textTheme
                                .bodyLarge,
                          ),
                        );
                      }

                      return ListView.builder(

                        itemCount:
                        filteredDocs.length,

                        itemBuilder:
                            (context, index) {

                          final data =
                          filteredDocs[index]
                              .data();

                          final timestamp =
                          data["createdAt"]
                              as Timestamp?;

                          final date =
                          timestamp != null

                              ? "${timestamp.toDate().day}/${timestamp.toDate().month}/${timestamp.toDate().year}"

                              : "Unknown date";

                          return Container(

                            margin:
                            const EdgeInsets.only(
                              bottom: 18,
                            ),

                            padding:
                            const EdgeInsets.all(24),

                            decoration: BoxDecoration(

                              color: Colors.white,

                              borderRadius:
                              BorderRadius.circular(
                                24,
                              ),

                              boxShadow: [

                                BoxShadow(
                                  color:
                                  AppColors.primary
                                      .withOpacity(
                                    0.04,
                                  ),

                                  blurRadius: 20,
                                ),
                              ],
                            ),

                            child: Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,

                              children: [

                                Row(
                                  children: [

                                    Container(

                                      width: 44,
                                      height: 44,

                                      decoration:
                                      BoxDecoration(

                                        color:
                                        AppColors
                                            .surfaceContainer,

                                        borderRadius:
                                        BorderRadius.circular(
                                          14,
                                        ),
                                      ),

                                      child:
                                      const Icon(

                                        Icons.auto_awesome,

                                        color:
                                        AppColors.primary,
                                      ),
                                    ),

                                    const SizedBox(
                                      width: 16,
                                    ),

                                    Expanded(

                                      child: Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,

                                        children: [

                                          Text(

                                            data["input"] ??
                                                "",

                                            style: Theme.of(
                                              context,
                                            )
                                                .textTheme
                                                .headlineSmall,
                                          ),

                                          const SizedBox(
                                            height: 4,
                                          ),

                                          Text(

                                            date,

                                            style: Theme.of(
                                              context,
                                            )
                                                .textTheme
                                                .labelMedium
                                                ?.copyWith(
                                              color:
                                              AppColors
                                                  .textSecondary,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    IconButton(

                                      onPressed:
                                          () async {

                                        await firestoreService
                                            .deleteInsight(

                                          filteredDocs[index]
                                              .id,
                                        );

                                        await loadStats();
                                      },

                                      icon: const Icon(
                                        Icons.delete_outline,
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(
                                  height: 18,
                                ),

                                GestureDetector(

                                  onTap: () {

                                    showModalBottomSheet(

                                      context: context,

                                      isScrollControlled: true,

                                      backgroundColor:
                                      Colors.transparent,

                                      builder: (_) {

                                        return Container(

                                          padding:
                                          const EdgeInsets.all(28),

                                          decoration:
                                          const BoxDecoration(

                                            color: Colors.white,

                                            borderRadius:
                                            BorderRadius.vertical(
                                              top:
                                              Radius.circular(32),
                                            ),
                                          ),

                                          child:
                                          SingleChildScrollView(

                                            child: Column(
                                              crossAxisAlignment:
                                              CrossAxisAlignment.start,

                                              children: [

                                                Text(

                                                  data["input"] ?? "",

                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .headlineMedium,
                                                ),

                                                const SizedBox(
                                                  height: 10,
                                                ),

                                                Text(

                                                  date,

                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .labelLarge
                                                      ?.copyWith(
                                                    color:
                                                    AppColors.textSecondary,
                                                  ),
                                                ),

                                                const SizedBox(
                                                  height: 24,
                                                ),

                                                Text(

                                                  data["result"] ?? "",

                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .bodyLarge,
                                                ),
                                              ],
                                            ),
                                          ),
                                        );
                                      },
                                    );
                                  },

                                  child: Text(

                                    data["result"] ??
                                        "",

                                    maxLines: 4,

                                    overflow:
                                    TextOverflow.ellipsis,

                                    style: Theme.of(
                                      context,
                                    )
                                        .textTheme
                                        .bodyMedium,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget quickStat({

    required String title,

    required String value,

    required IconData icon,
  }) {

    return Container(

      padding:
      const EdgeInsets.symmetric(
        vertical: 18,
      ),

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius:
        BorderRadius.circular(20),
      ),

      child: Column(

        children: [

          Icon(

            icon,

            color:
            AppColors.primary,
          ),

          const SizedBox(height: 10),

          Text(

            value,

            style: const TextStyle(

              fontSize: 20,

              fontWeight:
              FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),

          Text(title),
        ],
      ),
    );
  }
}