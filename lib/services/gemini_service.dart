import 'dart:convert';

import 'package:http/http.dart' as http;

class GeminiService {

  static const String apiKey =
    "YOUR-API-KEY";

  static Future<Map<String, String>>
  analyzeExpression(String text) async {

    final url = Uri.parse(
      "https://openrouter.ai/api/v1/chat/completions",
    );

    final response = await http.post(

      url,

      headers: {

        "Authorization":
        "Bearer $apiKey",

        "Content-Type":
        "application/json",
      },

      body: jsonEncode({

        "model":
        "openai/gpt-3.5-turbo",

        "messages": [

          {
            "role": "system",

            "content":
            """
You are Lexora, an elegant literary English companion focused on poetic, expressive, and emotionally nuanced language.

Analyze the user's text deeply in a refined and immersive way.

Respond ONLY in this exact format:

Meaning:
A clear explanation of the overall meaning.

English Explanation:
A deeper literary interpretation in elegant English.

Indonesian Explanation:
A natural Indonesian explanation capturing the emotional nuance.

Nuance/Tone:
Describe the emotional atmosphere, subtle feeling, and literary tone conveyed by the expression.

Naturalness:
Explain whether the expression sounds natural, poetic, emotionally intense, distant, intimate, formal, or conversational in real English usage.

Expression Type:
Identify whether the sentence feels poetic, literary, reflective, romantic, melancholic, conversational, or emotionally restrained.

Example:
Create one original poetic or expressive sentence inspired by the same emotional energy and writing style.

Keep the response emotionally intelligent, aesthetic, literary, and human-like — not robotic, academic, or overly technical.
"""
          },

          {
            "role": "user",
            "content": text,
          }

        ]
      }),
    );

    final data =
    jsonDecode(response.body);

    print(data);

    if (data["choices"] == null) {

      throw Exception(
        data["error"]["message"],
      );
    }

    final output =
    data["choices"][0]
    ["message"]["content"];

    return {
      "result": output,
    };
  }
}