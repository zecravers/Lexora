import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class VocabularyPage extends StatefulWidget {
  const VocabularyPage({super.key});

  @override
  State<VocabularyPage> createState() =>
      _VocabularyPageState();
}

class _VocabularyPageState
    extends State<VocabularyPage> {

      bool showSavedOnly = false;

  final List<Map<String, dynamic>>
  vocabularyWords = [

    {
      "word": "Ephemeral",

      "meaning":
      "Lasting for a very short time.",

      "example":
      "Beauty can often feel ephemeral.",

      "difficulty":
      "Advanced",

      "saved": false,
    },

    {
      "word": "Serendipity",

      "meaning":
      "Finding something good unexpectedly.",

      "example":
      "Meeting her was pure serendipity.",

      "difficulty":
      "Intermediate",

      "saved": false,
    },

    {
      "word": "Eloquent",

      "meaning":
      "Fluent and persuasive in speaking.",

      "example":
      "He gave an eloquent speech.",

      "difficulty":
      "Intermediate",

      "saved": false,
    },

    {
      "word": "Melancholy",

      "meaning":
      "A deep gentle sadness.",

      "example":
      "The song filled her with melancholy.",

      "difficulty":
      "Advanced",

      "saved": false,
    },

    {
      "word": "Resilient",

      "meaning":
      "Able to recover quickly from difficulties.",

      "example":
      "Children are often resilient.",

      "difficulty":
      "Beginner",

      "saved": false,
    },
  ];

  @override
  Widget build(BuildContext context) {

    final filteredWords =
    showSavedOnly

        ? vocabularyWords
        .where(
          (word) =>
          word["saved"] == true,
    )
        .toList()

        : vocabularyWords;
        
    return Scaffold(

      backgroundColor:
      AppColors.background,

      appBar: AppBar(

        backgroundColor:
        Colors.transparent,

        elevation: 0,

        title: Text(

          "Vocabulary",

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

              "Expand your English vocabulary beautifully.",

              style: Theme.of(context)
                  .textTheme
                  .bodyLarge
                  ?.copyWith(
                color:
                AppColors.textSecondary,
              ),
            ),

            const SizedBox(height: 32),
            Row(

              children: [

                FilterChip(

                  label: const Text(
                    "Saved Only",
                  ),

                  selected:
                  showSavedOnly,

                  onSelected: (value) {

                    setState(() {

                      showSavedOnly =
                          value;
                    });
                  },
                ),
              ],
            ),

            const SizedBox(height: 20),

            Expanded(

              child: ListView.builder(

                itemCount:
                filteredWords.length,

                itemBuilder:
                    (context, index) {

                  final word =
                  filteredWords[index];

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

                            Expanded(

                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment
                                    .start,

                                children: [

                                  Text(

                                    word["word"],

                                    style:
                                    Theme.of(context)
                                        .textTheme
                                        .headlineSmall,
                                  ),

                                  const SizedBox(
                                    height: 8,
                                  ),

                                  Container(

                                    padding:
                                    const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 6,
                                    ),

                                    decoration:
                                    BoxDecoration(

                                      color:
                                      AppColors
                                          .surfaceContainer,

                                      borderRadius:
                                      BorderRadius.circular(
                                        999,
                                      ),
                                    ),

                                    child: Text(

                                      word["difficulty"],

                                      style:
                                      Theme.of(context)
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
                            ),

                            IconButton(

                              onPressed: () {

                                setState(() {

                                  word["saved"] =
                                  !word["saved"];
                                });
                              },

                              icon: Icon(

                                word["saved"]

                                    ? Icons.bookmark

                                    : Icons
                                    .bookmark_border,

                                color:
                                AppColors.primary,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),

                        Text(

                          word["meaning"],

                          style: Theme.of(context)
                              .textTheme
                              .bodyLarge,
                        ),

                        const SizedBox(height: 18),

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

                            word["example"],

                            style:
                            Theme.of(context)
                                .textTheme
                                .bodyMedium,
                          ),
                        ),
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