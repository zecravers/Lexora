import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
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

  Future<void> loadSavedWords()
  async {

    final user =
        FirebaseAuth
            .instance
            .currentUser;

    if (user == null) return;

    final snapshot =
        await FirebaseFirestore
            .instance
            .collection("users")
            .doc(user.uid)
            .collection(
          "savedVocabulary",
        )
            .get();

    final savedWords =
        snapshot.docs
            .map(
              (doc) => doc.id,
        )
            .toList();

    setState(() {

      for (var word
      in vocabularyWords) {

        word["saved"] =
            savedWords.contains(
              word["word"],
            );
      }
    });
  }

  @override
  void initState() {

    super.initState();

    loadSavedWords();
  }

  final List<Map<String, dynamic>>
  vocabularyWords = [

    {

      "word": "Ephemeral",

      "meaning":
      "Temporary and fleeting, often associated with fragile beauty or emotions that do not last.",

      "example":
      "Their happiness felt ephemeral, like sunlight before rain.",

      "nuance":
      "Carries a poetic sense of impermanence and emotional fragility.",

      "synonyms":
      "fleeting • transient • short-lived",

      "vibe":
      "fragile • poetic • reflective",

      "whenToUse":
      "Used in poetic writing, emotional storytelling, and reflective conversations.",

      "avoidWhen":
      "Avoid using it in technical or highly formal writing because it sounds emotionally expressive.",

      "category":
      "Poetic Expression",

      "saved": false,
    },

    {

      "word": "Serendipity",

      "meaning":
      "The occurrence of finding something beautiful or valuable unexpectedly.",

      "example":
      "Meeting her in that quiet bookstore felt like pure serendipity.",

      "nuance":
      "Often conveys warmth, fate, and unexpected emotional connection.",

      "synonyms":
      "fortunate chance • happy accident • destiny",

      "vibe":
      "warm • hopeful • intimate",

      "whenToUse":
      "Used when describing beautiful coincidences, emotional encounters, or meaningful moments.",

      "avoidWhen":
      "Avoid using it in highly formal or technical contexts because it feels emotionally expressive.",

      "category":
      "Emotional Expression",

      "saved": false,
    },

    {

      "word": "Melancholy",

      "meaning":
      "A deep, reflective sadness that feels gentle rather than chaotic.",

      "example":
      "The empty train station carried a strange melancholy.",

      "nuance":
      "Frequently used in literature to express quiet emotional heaviness.",

      "synonyms":
      "sorrow • wistfulness • gloom",

      "vibe":
      "sad • reflective • heavy",

      "whenToUse":
      "Used in reflective writing, emotional storytelling, and literary descriptions of sadness.",

      "avoidWhen":
      "Avoid using it for casual temporary sadness because melancholy implies deeper emotional weight.",

      "category":
      "Literary Emotion",

      "saved": false,
    },

    {

      "word": "Eloquent",

      "meaning":
      "Able to express thoughts and emotions beautifully and fluently.",

      "example":
      "Her silence was somehow more eloquent than words.",

      "nuance":
      "Suggests elegance, emotional intelligence, and expressive clarity.",

      "synonyms":
      "expressive • articulate • poetic",

      "vibe":
      "elegant • intelligent • expressive",

      "whenToUse":
      "Used to describe beautiful, emotionally powerful, or articulate communication.",

      "avoidWhen":
      "Avoid using it for casual everyday conversation because it sounds refined and literary.",

      "category":
      "Expressive Language",

      "saved": false,
    },

    {

      "word": "Ethereal",

      "meaning":
      "Extremely delicate, soft, and almost otherworldly in beauty.",

      "example":
      "The ethereal glow of the moon softened the entire room.",

      "nuance":
      "Often used to describe dreamlike beauty or fragile atmosphere.",

      "synonyms":
      "delicate • heavenly • airy",

      "vibe":
      "dreamlike • delicate • soft",

      "whenToUse":
      "Used to describe fragile beauty, atmosphere, light, or emotionally surreal moments.",

      "avoidWhen":
      "Avoid using it for ordinary physical descriptions because it implies unreal or heavenly beauty.",

      "category":
      "Poetic Imagery",

      "saved": false,
    },

    {

      "word": "Limerence",

      "meaning":
      "An intense emotional obsession or longing for another person.",

      "example":
      "His limerence blurred the line between love and illusion.",

      "nuance":
      "Captures emotional fixation, yearning, and romantic vulnerability.",

      "synonyms":
      "infatuation • obsession • yearning",

      "vibe":
      "obsessive • romantic • vulnerable",

      "whenToUse":
      "Used when describing intense emotional longing or romantic obsession.",

      "avoidWhen":
      "Avoid using it casually because limerence describes psychologically intense attachment.",

      "category":
      "Romantic Emotion",

      "saved": false,
    },

    {

      "word": "Solitude",

      "meaning":
      "The state of being alone without necessarily feeling lonely.",

      "example":
      "She found comfort in the solitude of midnight walks.",

      "nuance":
      "Often carries a peaceful, introspective emotional tone.",

      "synonyms":
      "seclusion • isolation • privacy",

      "vibe":
      "quiet • peaceful • introspective",

      "whenToUse":
      "Used when describing comforting aloneness, reflection, or emotional space.",

      "avoidWhen":
      "Avoid confusing it with loneliness because solitude often carries peace rather than sadness.",

      "category":
      "Reflective Emotion",

      "saved": false,
    },

    {

      "word": "Yearning",

      "meaning":
      "A deep emotional longing for something distant or unattainable.",

      "example":
      "His voice carried a quiet yearning for the past.",

      "nuance":
      "Commonly used in poetic and emotional writing.",

      "synonyms":
      "longing • desire • craving",

      "vibe":
      "longing • emotional • wistful",

      "whenToUse":
      "Used to express deep emotional desire for something distant, lost, or unattainable.",

      "avoidWhen":
      "Avoid using it for simple wants or casual preferences because it implies emotional depth.",

      "category":
      "Emotional Expression",

      "saved": false,
    },

    {

      "word": "Nostalgia",

      "meaning":
      "A sentimental longing for the past and moments that once felt meaningful.",

      "example":
      "That old song filled her with nostalgia.",

      "nuance":
      "Blends warmth, memory, and emotional ache.",

      "synonyms":
      "sentimentality • remembrance • longing",

      "vibe":
      "sentimental • warm • bittersweet",

      "whenToUse":
      "Used when reflecting emotionally on meaningful memories or the past.",

      "avoidWhen":
      "Avoid using it for recent memories that lack emotional attachment or sentimental value.",

      "category":
      "Memory & Emotion",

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

                                      word["category"],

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

                              onPressed: () async {

                                final user =
                                    FirebaseAuth
                                        .instance
                                        .currentUser;

                                if (user == null) return;

                                final docRef =
                                    FirebaseFirestore
                                        .instance
                                        .collection("users")
                                        .doc(user.uid)
                                        .collection(
                                      "savedVocabulary",
                                    )
                                        .doc(
                                      word["word"],
                                    );

                                setState(() {

                                  word["saved"] =
                                  !word["saved"];
                                });

                                if (word["saved"]) {

                                  await docRef.set({

                                    "word":
                                    word["word"],

                                    "meaning":
                                    word["meaning"],

                                    "example":
                                    word["example"],
                                  });
                                }

                                else {

                                  await docRef.delete();
                                }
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

                        const SizedBox(height: 20),

                        Text(

                          "Nuance",

                          style: TextStyle(

                            fontWeight:
                            FontWeight.bold,

                            color:
                            AppColors.primary,
                          ),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          word["nuance"],
                        ),

                        const SizedBox(height: 20),

                        Text(

                          "Synonyms",

                          style: TextStyle(

                            fontWeight:
                            FontWeight.bold,

                            color:
                            AppColors.primary,
                          ),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          word["synonyms"],
                        ),
                        
                        const SizedBox(height: 20),

                          Text(

                            "Vibe",

                            style: TextStyle(

                              fontWeight:
                              FontWeight.bold,

                              color:
                              AppColors.primary,
                            ),
                          ),

                          const SizedBox(height: 8),

                          Text(
                            word["vibe"],
                          ),

                          const SizedBox(height: 20),

                          Text(

                            "When To Use",

                            style: TextStyle(

                              fontWeight:
                              FontWeight.bold,

                              color:
                              AppColors.primary,
                            ),
                          ),

                          const SizedBox(height: 8),

                          Text(
                            word["whenToUse"],
                          ),

                          const SizedBox(height: 20),

                          Text(

                            "Avoid When",

                            style: TextStyle(

                              fontWeight:
                              FontWeight.bold,

                              color:
                              AppColors.primary,
                            ),
                          ),

                          const SizedBox(height: 8),

                          Text(
                            word["avoidWhen"],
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