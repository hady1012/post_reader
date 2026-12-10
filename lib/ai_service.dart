import 'dart:convert';
import 'package:http/http.dart' as http;

/// Challenge: talk to an AI model (Anthropic Claude Messages API).
///
/// The key is NOT in the code. Pass it at run time:
///   flutter run --dart-define=AI_API_KEY=your_key_here
/// Optional: --dart-define=AI_MODEL=claude-sonnet-5-5
class AiService {
  static const _apiKey = String.fromEnvironment('AI_API_KEY');
  static const _model =
      String.fromEnvironment('AI_MODEL', defaultValue: 'claude-haiku-5-5');
  static const _endpoint = 'https://api.anthropic.com/v1/messages';

  Future<String> ask(String prompt) async {
    if (_apiKey.isEmpty) {
      throw Exception(
          'No API key. Run with --dart-define=AI_API_KEY=your_key_here');
    }

    final response = await http
        .post(
          Uri.parse(_endpoint),
          headers: {
            'Content-Type': 'application/json',
            'x-api-key': _apiKey, // Anthropic uses x-api-key, not Bearer
            'anthropic-version': '2023-06-01',
            // Needed only when running in Chrome (browser CORS):
            'anthropic-dangerous-direct-browser-access': 'true',
          },
          body: jsonEncode({
            'model': _model,
            'max_tokens': 1024,
            'messages': [
              {'role': 'user', 'content': prompt},
            ],
          }),
        )
        .timeout(const Duration(seconds: 60));

    if (response.statusCode != 200) {
      throw Exception('AI request failed (${response.statusCode}): '
          '${response.body}');
    }

    // Response shape: { "content": [ { "type": "text", "text": "..." } ], ... }
    final data = jsonDecode(utf8.decode(response.bodyBytes))
        as Map<String, dynamic>;
    final content = data['content'] as List<dynamic>;
    return content
        .where((block) => block['type'] == 'text')
        .map((block) => block['text'] as String)
        .join('\n');
  }
}
