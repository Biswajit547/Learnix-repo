import 'dart:convert';
import 'package:http/http.dart' as http;

class AIService {
  static const String _baseUrl = "https://api.openai.com/v1/chat/completions";
  
  static get _apiKey => null;

  static Future<String> getAIResponse(
    List<Map<String, String>> conversation,
    String subject,
  ) async {
    String systemPrompt = _getSystemPrompt(subject);

    List<Map<String, String>> messages = [
      {"role": "system", "content": systemPrompt},
      ...conversation,
    ];

    final response = await http.post(
      Uri.parse(_baseUrl),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $_apiKey",
      },
      body: jsonEncode(
          {"model": "gpt-4o-mini", "messages": messages, "temperature": 0.7}),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data["choices"][0]["message"]["content"];
    } else {
      return "Error: ${response.statusCode}";
    }
  }

  static String _getSystemPrompt(String subject) {
    switch (subject) {
      case "Math":
        return "You are a math tutor. Always explain step-by-step clearly.";
      case "Science":
        return "You are a science teacher. Explain concepts clearly with examples.";
      case "Coding":
        return "You are a programming tutor. Provide code examples with explanations.";
      default:
        return "You are a helpful academic tutor.";
    }
  }
}
