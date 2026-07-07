import 'dart:convert';
import 'package:http/http.dart' as http;

class HuggingFaceService {
  // You can replace this model name with any pre-trained model from Hugging Face
  final String apiUrl =
      "https://api-inference.huggingface.co/models/bhadresh-savani/distilbert-base-uncased-emotion";
  final String apiKey = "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"; // 🔒 Replace with your key

  Future<String> predictEmotion(List<String> answers) async {
    // Join the list of answers into a single text string
    final combinedInput = answers.join(". ");

    final response = await http.post(
      Uri.parse(apiUrl),
      headers: {
        "Authorization": "Bearer $apiKey",
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "inputs": combinedInput,
      }),
    );

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);

      // Handle both model output formats (some return List<List<Map>>)
      if (body is List && body.isNotEmpty) {
        final predictions = body[0];
        if (predictions is List && predictions.isNotEmpty) {
          // Find label with highest score
          predictions.sort((a, b) =>
              (b['score'] as double).compareTo(a['score'] as double));
          return predictions.first['label'] ?? "Unknown";
        }
      }
      return "Unknown";
    } else {
      throw Exception("Failed to fetch prediction: ${response.body}");
    }
  }
}
