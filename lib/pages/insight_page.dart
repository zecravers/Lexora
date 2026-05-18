import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../services/firestore_service.dart';
import '../services/gemini_service.dart';
import '../theme/app_colors.dart';

class InsightPage extends StatefulWidget {
  const InsightPage({super.key});

  @override
  State<InsightPage> createState() =>
      _InsightPageState();
}

class _InsightPageState
    extends State<InsightPage> {

  final textController =
      TextEditingController();

  final firestoreService =
      FirestoreService();

  bool isLoading = false;

  String meaning = "";
  String englishExplanation = "";
  String indonesianExplanation = "";
  String nuance = "";
  String example = "";

  Future<void> analyzeText() async {

    if (textController.text
        .trim()
        .isEmpty) {
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {

      final result =
      await GeminiService
          .analyzeExpression(
        textController.text.trim(),
      );

      final output =
          result["result"] ?? "";

      String extract(String label) {

        final regex = RegExp(
          "$label:(.*)",
          caseSensitive: false,
        );

        final match =
        regex.firstMatch(output);

        if (match != null) {

          return match.group(1)!
              .trim();
        }

        return "";
      }

      setState(() {

        meaning =
            extract("Meaning");

        englishExplanation =
            extract("English Explanation");

        indonesianExplanation =
            extract("Indonesian Explanation");

        nuance =
            extract("Nuance/Tone");

        example =
            extract("Example");

        isLoading = false;
      });

      await firestoreService
          .saveInsight(

        input:
        textController.text.trim(),

        result:
        output,
      );

      if (!context.mounted) {
        return;
      }

      ScaffoldMessenger.of(context)
          .showSnackBar(

        SnackBar(

          content: const Text(
            "Insight saved to your library.",
          ),

          behavior:
          SnackBarBehavior.floating,

          backgroundColor:
          AppColors.primary,
        ),
      );

    } catch (e) {

      setState(() {
        isLoading = false;
      });

      ScaffoldMessenger.of(context)
          .showSnackBar(

        SnackBar(
          content:
          Text("ERROR: $e"),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
      AppColors.background,

      appBar: AppBar(

        backgroundColor:
        Colors.transparent,

        elevation: 0,

        title: Text(
          "Expression Insight",

          style: Theme.of(context)
              .textTheme
              .headlineSmall,
        ),
      ),

      body: SingleChildScrollView(

        padding:
        const EdgeInsets.all(24),

        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            Text(
              "Analyze nuanced English expressions beautifully.",

              style: Theme.of(context)
                  .textTheme
                  .bodyLarge
                  ?.copyWith(
                color:
                AppColors.textSecondary,
              ),
            ),

            const SizedBox(height: 40),

            Container(

              padding:
              const EdgeInsets.all(20),

              decoration: BoxDecoration(

                color: Colors.white,

                borderRadius:
                BorderRadius.circular(24),
              ),

              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  TextField(

                    controller:
                    textController,

                    maxLines: 5,

                    decoration:
                    const InputDecoration(

                      hintText:
                      "Type a sentence or expression...",

                      border:
                      InputBorder.none,
                    ),
                  ),

                  const SizedBox(height: 32),

                  Row(

                    mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,

                    children: [

                      Text(

                        "Recent Searches",

                        style: Theme.of(context)
                            .textTheme
                            .headlineSmall,
                      ),

                      Container(

                        padding:
                        const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),

                        decoration: BoxDecoration(

                          color:
                          AppColors.surfaceContainer,

                          borderRadius:
                          BorderRadius.circular(999),
                        ),

                        child: Text(

                          "LAST 3",

                          style: Theme.of(context)
                              .textTheme
                              .labelMedium
                              ?.copyWith(
                            color:
                            AppColors.primary,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 18),

                  StreamBuilder(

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

                        .limit(3)

                        .snapshots(),

                    builder:
                        (context, snapshot) {

                      if (!snapshot.hasData) {

                        return const SizedBox();
                      }

                      final docs =
                      snapshot.data!.docs;

                      if (docs.isEmpty) {

                        return Text(

                          "No recent searches yet.",

                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium,
                        );
                      }

                      return Column(

                        children:
                        docs.map((doc) {

                          final data =
                          doc.data();

                          return Container(

                            width: double.infinity,

                            margin:
                            const EdgeInsets.only(
                              bottom: 14,
                            ),

                            decoration: BoxDecoration(

                              color:
                              AppColors.surfaceContainer,

                              borderRadius:
                              BorderRadius.circular(
                                20,
                              ),
                            ),

                            child: InkWell(

                              borderRadius:
                              BorderRadius.circular(
                                20,
                              ),

                              onTap: () {

                                textController.text =
                                    data["input"] ?? "";
                              },

                              child: Padding(

                                padding:
                                const EdgeInsets.all(
                                  18,
                                ),

                                child: Row(

                                  children: [

                                    const Icon(
                                      Icons.history,

                                      color:
                                      AppColors.primary,
                                    ),

                                    const SizedBox(
                                      width: 16,
                                    ),

                                    Expanded(

                                      child: Text(

                                        data["input"] ?? "",

                                        style: Theme.of(
                                          context,
                                        )
                                            .textTheme
                                            .bodyLarge,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );

                        }).toList(),
                      );
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            SizedBox(

              width: double.infinity,

              child: ElevatedButton(

                onPressed:
                isLoading
                    ? null
                    : analyzeText,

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

                    ? const CircularProgressIndicator(
                  color: Colors.white,
                )

                    : const Text(
                  "ANALYZE",
                ),
              ),
            ),

            const SizedBox(height: 36),

            if (meaning.isEmpty &&
                !isLoading)

              Container(

                width: double.infinity,

                padding:
                const EdgeInsets.all(32),

                decoration: BoxDecoration(

                  color: Colors.white,

                  borderRadius:
                  BorderRadius.circular(28),
                ),

                child: Column(

                  children: [

                    Container(

                      width: 80,
                      height: 80,

                      decoration: BoxDecoration(

                        color:
                        AppColors.surfaceContainer,

                        borderRadius:
                        BorderRadius.circular(
                          24,
                        ),
                      ),

                      child: const Icon(

                        Icons.auto_awesome,

                        size: 38,

                        color:
                        AppColors.primary,
                      ),
                    ),

                    const SizedBox(height: 24),

                    Text(

                      "Analyze Any Expression",

                      style: Theme.of(context)
                          .textTheme
                          .headlineSmall,
                    ),

                    const SizedBox(height: 12),

                    Text(

                      "Explore meanings, nuance, tone, and deeper explanations instantly with AI.",

                      textAlign: TextAlign.center,

                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium
                          ?.copyWith(
                        color:
                        AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),

            if (meaning.isNotEmpty) ...[

              insightCard(
                context,
                title: "Meaning",
                content: meaning,
              ),

              insightCard(
                context,
                title: "English Explanation",
                content:
                englishExplanation,
              ),

              insightCard(
                context,
                title:
                "Indonesian Explanation",
                content:
                indonesianExplanation,
              ),

              insightCard(
                context,
                title: "Nuance / Tone",
                content: nuance,
              ),

              insightCard(
                context,
                title: "Example",
                content: example,
              ),
            ],

            const SizedBox(height: 40),

            Row(

              mainAxisAlignment:
              MainAxisAlignment.spaceBetween,

              children: [

                Text(

                  "Recent Insights",

                  style: Theme.of(context)
                      .textTheme
                      .headlineSmall,
                ),

                Container(

                  padding:
                  const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),

                  decoration: BoxDecoration(

                    color:
                    AppColors.surfaceContainer,

                    borderRadius:
                    BorderRadius.circular(999),
                  ),

                  child: Text(

                    "LAST SAVED",

                    style: Theme.of(context)
                        .textTheme
                        .labelMedium
                        ?.copyWith(
                      color:
                      AppColors.primary,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            StreamBuilder(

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

                  return const SizedBox
                      .shrink();
                }

                final docs =
                snapshot.data!.docs;

                if (docs.isEmpty) {

                  return Text(

                    "No insights yet.",

                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium,
                  );
                }

                return Column(

                  children:
                  docs.map((doc) {

                    final data =
                    doc.data();

                    return Container(

                      width: double.infinity,

                      margin:
                      const EdgeInsets.only(
                        bottom: 16,
                      ),

                      decoration: BoxDecoration(

                        color: Colors.white,

                        borderRadius:
                        BorderRadius.circular(
                          20,
                        ),
                      ),

                      child: InkWell(

                        borderRadius:
                        BorderRadius.circular(20),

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
                                    top: Radius.circular(32),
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

                        child: Padding(

                          padding:
                          const EdgeInsets.all(20),

                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,

                            children: [

                              Text(

                                data["input"] ?? "",

                                style: Theme.of(context)
                                    .textTheme
                                    .headlineSmall,
                              ),

                              const SizedBox(
                                height: 12,
                              ),

                              Text(

                                data["result"] ?? "",

                                maxLines: 3,

                                overflow:
                                TextOverflow.ellipsis,

                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium,
                              ),
                            ],
                          ),
                        ),
                      ),
                    );

                  }).toList(),
                );
              },
            ),

            const SizedBox(height: 120),
          ],
        ),
      ),
    );
  }

  Widget insightCard(
      BuildContext context, {

        required String title,

        required String content,
      }) {

    String emoji = "✨";

    if (title == "Meaning") {

      emoji = "💡";
    }

    else if (
    title ==
        "English Explanation") {

      emoji = "📘";
    }

    else if (
    title ==
        "Indonesian Explanation") {

      emoji = "🇮🇩";
    }

    else if (
    title ==
        "Nuance / Tone") {

      emoji = "🎭";
    }

    else if (
    title == "Example") {

      emoji = "📝";
    }

    return Container(

      width: double.infinity,

      margin:
      const EdgeInsets.only(
        bottom: 20,
      ),

      padding:
      const EdgeInsets.all(24),

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius:
        BorderRadius.circular(24),

        boxShadow: [

          BoxShadow(
            color:
            AppColors.primary
                .withOpacity(0.04),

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

              Text(

                emoji,

                style:
                const TextStyle(
                  fontSize: 24,
                ),
              ),

              const SizedBox(
                width: 10,
              ),

              Text(

                title,

                style: Theme.of(context)
                    .textTheme
                    .headlineSmall,
              ),
            ],
          ),

          const SizedBox(height: 14),

          Text(

            content,

            style: Theme.of(context)
                .textTheme
                .bodyLarge,
          ),
        ],
      ),
    );
  }
}