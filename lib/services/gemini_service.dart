import 'dart:convert';

import 'package:http/http.dart' as http;

class GeminiService {

  static const String apiKey =
    "YOUR_OPENROUTER_API_KEY";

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
You are an English expression analyzer.

Respond ONLY in this exact format:

Meaning: ...

English Explanation: ...

Indonesian Explanation: ...

Nuance/Tone: ...

Example: ...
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