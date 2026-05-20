import 'dart:math';
import 'package:flutter/material.dart';
import '../data/question_data.dart';
import '../services/firestore_service.dart';
import '../theme/app_colors.dart';
import 'grammar_page.dart';
import 'vocabulary_page.dart';

class PracticePage extends StatefulWidget {
  const PracticePage({super.key});

  @override
  State<PracticePage> createState() =>
      _PracticePageState();
}

class _PracticePageState
    extends State<PracticePage> {

  String selectedCategory =
    "Literary";

  int score = 0;

  final firestoreService =
      FirestoreService();

  int currentQuestion = 0;

  String feedback = "";

  bool quizFinished = false;

  late List<Map<String, dynamic>>
  questions;

  @override
  void initState() {

    super.initState();

    questions =
        questionData.where(

          (question) =>

      question["category"] ==
          selectedCategory,

    ).toList();

    questions.shuffle(
      Random(),
    );
  }

  void answerQuestion(
      String selected) {

    final correct =
    questions[currentQuestion]
    ["answer"];

    if (selected == correct) {

      score++;

      firestoreService
          .savePracticeScore(
        score,
      );

      firestoreService
          .addXP(10);

      feedback =
      "Correct. Your literary intuition grows stronger.";
    }

    else {

      feedback =
      "Not quite. Nuanced language takes time to master.";
    }

    setState(() {});

    Future.delayed(
      const Duration(seconds: 8),

          () {

        if (currentQuestion <
            questions.length - 1) {

          setState(() {

            currentQuestion++;
            feedback = "";
          });
        }

        else {

          setState(() {

            quizFinished = true;
          });
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {

    if (quizFinished) {

      return Scaffold(

        backgroundColor:
        AppColors.background,

        body: Center(

          child: Padding(

            padding:
            const EdgeInsets.all(24),

            child: Column(
              mainAxisAlignment:
              MainAxisAlignment.center,

              children: [

                const Icon(
                  Icons.emoji_events,

                  size: 90,
                  color: Colors.amber,
                ),

                const SizedBox(height: 28),

                Text(
                  "Quiz Completed!",

                  style: Theme.of(context)
                      .textTheme
                      .headlineMedium,
                ),

                const SizedBox(height: 14),

                Text(
                  "Your Score: $score/${questions.length}",

                  style: Theme.of(context)
                      .textTheme
                      .bodyLarge,
                ),

                const SizedBox(height: 40),

                SizedBox(
                  width: double.infinity,

                  child: ElevatedButton(

                    onPressed: () {

                      setState(() {

                        score = 0;

                        currentQuestion = 0;

                        feedback = "";

                        quizFinished = false;

                        questions.shuffle(
                          Random(),
                        );
                      });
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

                      shape:
                      RoundedRectangleBorder(
                        borderRadius:
                        BorderRadius.circular(
                          20,
                        ),
                      ),
                    ),

                    child: const Text(
                      "RESTART QUIZ",
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final question =
    questions[currentQuestion];

    return Scaffold(

      backgroundColor:
      AppColors.background,

      appBar: AppBar(
        backgroundColor:
        Colors.transparent,

        elevation: 0,

        title: Text(
          "Practice",

          style: Theme.of(context)
              .textTheme
              .headlineSmall,
        ),
      ),

      body: SafeArea(

        child: SingleChildScrollView(

          padding:
          const EdgeInsets.all(24),

          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,

            children: [

              Text(
                "Score: $score",

                style: Theme.of(context)
                    .textTheme
                    .headlineSmall,
              ),

              const SizedBox(height: 18),

            Text(

              "$selectedCategory Quiz",

              style: Theme.of(context)
                  .textTheme
                  .headlineMedium,
            ),

            const SizedBox(height: 8),

              Text(
                "Question ${currentQuestion + 1} of ${questions.length}",

                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(
                  color:
                  AppColors.textSecondary,
                ),
              ),

              const SizedBox(height: 16),

              ClipRRect(

                borderRadius:
                BorderRadius.circular(999),

                child:
                LinearProgressIndicator(

                  value:
                  (currentQuestion + 1)
                      / questions.length,

                  minHeight: 10,

                  backgroundColor:
                  AppColors.surfaceContainer,

                  valueColor:
                  const AlwaysStoppedAnimation(
                    AppColors.primary,
                  ),
                ),
              ),

              const SizedBox(height: 28),

              SizedBox(

                height: 42,

                child: ListView(

                  scrollDirection:
                  Axis.horizontal,

                  children: [

                    buildCategoryChip(
                      "Literary",
                    ),

                    buildCategoryChip(
                      "Tone",
                    ),

                    buildCategoryChip(
                      "Vocabulary",
                    ),

                    buildCategoryChip(
                      "Grammar",
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              Row(

                children: [

                  Expanded(

                    child: GestureDetector(

                      onTap: () {

                        Navigator.push(

                          context,

                          MaterialPageRoute(

                            builder: (_) =>
                            const GrammarPage(),
                          ),
                        );
                      },

                      child: learningCard(

                        title: "Grammar",

                        icon:
                        Icons.spellcheck,
                      ),
                    ),
                  ),

                  const SizedBox(width: 14),

                  Expanded(

                    child: GestureDetector(

                      onTap: () {

                        Navigator.push(

                          context,

                          MaterialPageRoute(

                            builder: (_) =>
                            const VocabularyPage(),
                          ),
                        );
                      },

                      child: learningCard(

                        title: "Vocabulary",

                        icon:
                        Icons.translate,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 28),

              Container(

                width: double.infinity,

                padding:
                const EdgeInsets.all(28),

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
                      question["question"]
                      as String,

                      style: Theme.of(context)
                          .textTheme
                          .headlineSmall,
                    ),

                    const SizedBox(height: 28),

                    ...(question["options"]
                    as List<String>)
                        .map(

                          (option) {

                        return Padding(

                          padding:
                          const EdgeInsets.only(
                            bottom: 16,
                          ),

                          child:
                          SizedBox(
                            width:
                            double.infinity,

                            child:
                            ElevatedButton(

                              onPressed: () {
                                answerQuestion(
                                  option,
                                );
                              },

                              style:
                              ElevatedButton.styleFrom(
                                backgroundColor:
                                Colors.white,

                                foregroundColor:
                                Colors.black,

                                elevation: 0,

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

                                  side:
                                  BorderSide(
                                    color:
                                    AppColors.outline
                                        .withOpacity(
                                      0.2,
                                    ),
                                  ),
                                ),
                              ),

                              child:
                              Text(option),
                            ),
                          ),
                        );
                      },
                    ),

                    if (feedback
                        .isNotEmpty)

                      AnimatedContainer(

                        duration:
                        const Duration(
                          milliseconds: 300,
                        ),

                        margin:
                        const EdgeInsets.only(
                          top: 20,
                        ),

                        padding:
                        const EdgeInsets.all(18),

                        decoration: BoxDecoration(

                          color:
                          feedback ==
                                  "Correct. Your literary intuition grows stronger."

                              ? Colors.green.withOpacity(0.12)

                              : Colors.red.withOpacity(0.12),

                          borderRadius:
                          BorderRadius.circular(18),
                        ),

                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,

                          children: [

                            Row(

                              children: [

                                Icon(

                                  feedback ==
                                          "Correct. Your literary intuition grows stronger."

                                      ? Icons.check_circle

                                      : Icons.cancel,

                                  color:
                                  feedback ==
                                          "Correct. Your literary intuition grows stronger."

                                      ? Colors.green

                                      : Colors.red,
                                ),

                                const SizedBox(width: 12),

                                Expanded(

                                  child: Text(

                                    feedback,

                                    style: TextStyle(

                                      fontSize: 16,

                                      fontWeight:
                                      FontWeight.w600,

                                      color:
                                      feedback ==
                                              "Correct. Your literary intuition grows stronger."

                                          ? Colors.green

                                          : Colors.red,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 16),

                            Text(

                              question["explanation"],

                              style: TextStyle(

                                fontSize: 14,

                                height: 1.7,

                                color:
                                AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildCategoryChip(
    String category) {

  final isSelected =
      selectedCategory ==
          category;

  return Padding(

    padding:
    const EdgeInsets.only(
      right: 12,
    ),

    child: GestureDetector(

      onTap: () {

        setState(() {

          selectedCategory =
              category;

          questions =
              questionData.where(

                    (question) =>

                question["category"]
                    ==
                    selectedCategory,

          ).toList();

          questions.shuffle();

          currentQuestion = 0;

          score = 0;

          feedback = "";

          quizFinished = false;
        });
      },

      child: Container(

        padding:
        const EdgeInsets.symmetric(

          horizontal: 18,
          vertical: 10,
        ),

        decoration:
        BoxDecoration(

          color:
          isSelected

              ? AppColors.primary

              : Colors.white,

          borderRadius:
          BorderRadius.circular(
            999,
          ),
        ),

        child: Text(

          category,

          style: TextStyle(

            color:
            isSelected

                ? Colors.white

                : Colors.black,

            fontWeight:
            FontWeight.w600,
          ),
        ),
      ),
    ),
  );
}

    Widget learningCard({

      required String title,

      required IconData icon,
    }) {

      return Container(

        padding:
        const EdgeInsets.symmetric(
          vertical: 22,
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

            const SizedBox(height: 12),

            Text(title),
          ],
        ),
      );
    }
}
