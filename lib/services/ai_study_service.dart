import 'dart:convert';

import './gemini_client.dart';
import './gemini_service.dart';

class AIStudyService {
  static final AIStudyService _instance = AIStudyService._internal();
  late final GeminiClient _geminiClient;

  factory AIStudyService() {
    return _instance;
  }

  AIStudyService._internal() {
    final service = GeminiService();
    _geminiClient = GeminiClient(service.dio, service.authApiKey);
  }

  Future<List<String>> generateSummary(String content) async {
    try {
      final prompt = '''
Please create a comprehensive bullet-point summary of the following content. 
Format your response as a JSON array of strings, where each string is a complete summary point.
Keep each point concise but informative, covering the key concepts and important details.

Content:
$content

Response format: ["Point 1", "Point 2", "Point 3", ...]
''';

      final message = Message(role: 'user', content: prompt);
      final response = await _geminiClient.createChat(
        messages: [message],
        model: 'gemini-1.5-flash-002',
        maxTokens: 2048,
        temperature: 0.7,
      );

      // Parse the JSON response
      try {
        final jsonString = _extractJsonFromResponse(response.text);
        final List<dynamic> summaryData = jsonDecode(jsonString);
        return summaryData.cast<String>();
      } catch (e) {
        // Fallback: split by lines if JSON parsing fails
        return response.text
            .split('\n')
            .map((line) => line.trim())
            .where((line) => line.isNotEmpty && !line.startsWith('•'))
            .take(7)
            .toList();
      }
    } catch (e) {
      throw Exception('Failed to generate summary: ${e.toString()}');
    }
  }

  Future<List<Map<String, dynamic>>> generateMCQs(String content) async {
    try {
      final prompt = '''
Create 3-5 multiple choice questions based on the following content.
Format your response as a JSON array where each object has: question, options (array of 4 strings), correctAnswer (string), and explanation (string).

Content:
$content

Response format:
[
  {
    "question": "Question text?",
    "options": ["Option A", "Option B", "Option C", "Option D"],
    "correctAnswer": "Option A",
    "explanation": "Explanation text"
  }
]
''';

      final message = Message(role: 'user', content: prompt);
      final response = await _geminiClient.createChat(
        messages: [message],
        model: 'gemini-1.5-flash-002',
        maxTokens: 2048,
        temperature: 0.7,
      );

      try {
        final jsonString = _extractJsonFromResponse(response.text);
        final List<dynamic> mcqData = jsonDecode(jsonString);
        return mcqData.cast<Map<String, dynamic>>();
      } catch (e) {
        // Fallback: return empty list if JSON parsing fails
        return [];
      }
    } catch (e) {
      throw Exception('Failed to generate MCQs: ${e.toString()}');
    }
  }

  Future<List<Map<String, dynamic>>> generateQA(String content) async {
    try {
      final prompt = '''
Create 4-6 comprehensive question-answer pairs based on the following content.
Format your response as a JSON array where each object has: question (string) and answer (string).

Content:
$content

Response format:
[
  {
    "question": "Question text?",
    "answer": "Detailed answer explanation"
  }
]
''';

      final message = Message(role: 'user', content: prompt);
      final response = await _geminiClient.createChat(
        messages: [message],
        model: 'gemini-1.5-flash-002',
        maxTokens: 2048,
        temperature: 0.7,
      );

      try {
        final jsonString = _extractJsonFromResponse(response.text);
        final List<dynamic> qaData = jsonDecode(jsonString);
        return qaData.cast<Map<String, dynamic>>();
      } catch (e) {
        // Fallback: return empty list if JSON parsing fails
        return [];
      }
    } catch (e) {
      throw Exception('Failed to generate Q&A: ${e.toString()}');
    }
  }

  String _extractJsonFromResponse(String response) {
    // Remove markdown code blocks if present
    String cleaned = response.replaceAll('```json', '').replaceAll('```', '');

    // Find the first [ and last ] to extract JSON array
    int startIndex = cleaned.indexOf('[');
    int endIndex = cleaned.lastIndexOf(']');

    if (startIndex != -1 && endIndex != -1 && endIndex > startIndex) {
      return cleaned.substring(startIndex, endIndex + 1);
    }

    return cleaned.trim();
  }
}
