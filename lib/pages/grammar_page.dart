import 'package:flutter/material.dart';
import '../services/firestore_service.dart';
import '../theme/app_colors.dart';

class GrammarPage extends StatefulWidget {
  const GrammarPage({super.key});
  

  @override
  State<GrammarPage> createState() =>
      _GrammarPageState();
}

class _GrammarPageState
    extends State<GrammarPage> {

      final firestoreService =
          FirestoreService();

  int expandedIndex = -1;

  int selectedAnswer = -1;
  bool answered = false;

  final grammarTopics = [

    {
      "title": "Present Simple",

      "description":
      "Used for habits, routines, and facts.",

      "example":
      "She goes to school every day.",

      "question":
      "Which sentence uses Present Simple correctly?",

      "options": [

        "I am eating now.",

        "She goes to school every day.",

        "They were sleeping.",
      ],

      "answer": 1,
    },

    {
      "title": "Past Simple",

      "description":
      "Used for completed actions in the past.",

      "example":
      "We visited Bali last year.",

      "question":
      "Which sentence is Past Simple?",

      "options": [

        "I visit Bali.",

        "I am visiting Bali.",

        "I visited Bali.",
      ],

      "answer": 2,
    },

    {
      "title": "Articles",

      "description":
      "Using a, an, and the properly.",

      "example":
      "She bought an umbrella.",

      "question":
      "Which sentence uses articles correctly?",

      "options": [

        "She bought umbrella.",

        "She bought an umbrella.",

        "She bought the umbrella yesterdays.",
      ],

      "answer": 1,
    },
  ];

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

          "Grammar",

          style: Theme.of(context)
              .textTheme
              .headlineSmall,
        ),
      ),

      body: Padding(

        padding:
        const EdgeInsets.all(24),

        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            Text(

              "Strengthen your grammar fundamentals beautifully.",

              style: Theme.of(context)
                  .textTheme
                  .bodyLarge
                  ?.copyWith(
                color:
                AppColors.textSecondary,
              ),
            ),

            const SizedBox(height: 32),

            Expanded(

              child: ListView.builder(

                itemCount:
                grammarTopics.length,

                itemBuilder:
                    (context, index) {

                  final topic =
                  grammarTopics[index];

                  final isExpanded =
                      expandedIndex == index;

                  return AnimatedContainer(

                    duration:
                    const Duration(
                      milliseconds: 300,
                    ),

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

                        GestureDetector(

                          onTap: () {

                            setState(() {

                              if (expandedIndex ==
                                  index) {

                                expandedIndex = -1;
                              }

                              else {

                                expandedIndex =
                                    index;

                                selectedAnswer = -1;
                                answered = false;
                              }
                            });
                          },

                          child: Row(

                            children: [

                              Container(

                                width: 50,
                                height: 50,

                                decoration:
                                BoxDecoration(

                                  color:
                                  AppColors
                                      .surfaceContainer,

                                  borderRadius:
                                  BorderRadius.circular(
                                    16,
                                  ),
                                ),

                                child: const Icon(

                                  Icons.menu_book,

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
                                  CrossAxisAlignment
                                      .start,

                                  children: [

                                    Text(

                                      topic["title"]
                                      as String,

                                      style:
                                      Theme.of(context)
                                          .textTheme
                                          .headlineSmall,
                                    ),

                                    const SizedBox(
                                      height: 6,
                                    ),

                                    Text(

                                      topic["description"]
                                      as String,

                                      style:
                                      Theme.of(context)
                                          .textTheme
                                          .bodyMedium,
                                    ),
                                  ],
                                ),
                              ),

                              Icon(

                                isExpanded

                                    ? Icons.expand_less

                                    : Icons.expand_more,
                              ),
                            ],
                          ),
                        ),

                        if (isExpanded) ...[

                          const SizedBox(
                            height: 24,
                          ),

                          Container(

                            width: double.infinity,

                            padding:
                            const EdgeInsets.all(
                              18,
                            ),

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

                            child: Text(

                              topic["example"]
                              as String,

                              style:
                              Theme.of(context)
                                  .textTheme
                                  .bodyLarge,
                            ),
                          ),

                          const SizedBox(
                            height: 24,
                          ),

                          Text(

                            topic["question"]
                            as String,

                            style:
                            Theme.of(context)
                                .textTheme
                                .headlineSmall,
                          ),

                          const SizedBox(
                            height: 18,
                          ),

                          ...List.generate(

                            (topic["options"]
                            as List)
                                .length,

                                (optionIndex) {

                              final option =
                              (topic["options"]
                              as List)[optionIndex];

                              final isCorrect =
                                  optionIndex ==
                                      topic["answer"];

                              final isSelected =
                                  selectedAnswer ==
                                      optionIndex;

                              Color bg =
                              Colors.white;

                              if (isSelected) {

                                bg = isCorrect

                                    ? Colors.green
                                    .withOpacity(0.15)

                                    : Colors.red
                                    .withOpacity(0.15);
                              }

                              return GestureDetector(

                                onTap: answered

                                    ? null

                                    : () {

                                  setState(() {

                                    selectedAnswer =
                                        optionIndex;
                                        answered = true;

                                    if (optionIndex ==
                                        topic["answer"]) {

                                      firestoreService
                                          .addXP(5);

                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(

                                        const SnackBar(

                                          content: Text(
                                            "+5 XP earned!",
                                          ),
                                        ),
                                      );
                                    }
                                  });
                                },

                                child: Container(

                                  width:
                                  double.infinity,

                                  margin:
                                  const EdgeInsets.only(
                                    bottom: 14,
                                  ),

                                  padding:
                                  const EdgeInsets.all(
                                    18,
                                  ),

                                  decoration:
                                  BoxDecoration(

                                    color: bg,

                                    borderRadius:
                                    BorderRadius.circular(
                                      18,
                                    ),

                                    border:
                                    Border.all(

                                      color:
                                      AppColors.outline
                                          .withOpacity(
                                        0.2,
                                      ),
                                    ),
                                  ),

                                  child: Text(
                                    option,
                                  ),
                                ),
                              );
                            },
                          ),
                        ],
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}