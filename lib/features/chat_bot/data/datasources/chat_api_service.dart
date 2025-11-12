import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../models/message_model.dart';

class ChatBotApiService {
  final String apiKey;
  final String modelEndpoint;

  ChatBotApiService({required this.apiKey, required this.modelEndpoint});

  Future<MessageModel> sendMessage(String prompt) async {
    print("🛰 Sending request to Gemini API...");

    final url = Uri.parse("$modelEndpoint?key=$apiKey");

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "contents": [
          {
            "role": "user",
            "parts": [
              {"text": prompt}
            ]
          }
        ]
      }),
    );

    print("📡 Response status: ${response.statusCode}");
    print("📥 Raw response: ${response.body}");

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      String aiText = "No response from AI.";

      if (data['candidates'] != null &&
          data['candidates'].isNotEmpty &&
          data['candidates'][0]['content'] != null &&
          data['candidates'][0]['content']['parts'] != null &&
          data['candidates'][0]['content']['parts'].isNotEmpty) {
        aiText = data['candidates'][0]['content']['parts'][0]['text'] ?? aiText;
      } else if (data['candidates']?[0]?['output'] != null) {
        aiText = data['candidates'][0]['output'].toString();
      }

      print("🤖 AI Response: $aiText");

      return MessageModel(text: aiText, isUser: false);
    } else {
      print("❌ Error: ${response.statusCode}");
      print("❌ Body: ${response.body}");
      throw Exception("Error: ${response.statusCode} - ${response.body}");
    }
  }

  Future<MessageModel> sendImage({String? prompt, File? imageFile}) async {
    print("🛰 Sending request to Gemini API...");

    final url = Uri.parse("$modelEndpoint?key=$apiKey");

    final parts = <Map<String, dynamic>>[];

    if (prompt != null && prompt.isNotEmpty) {
      parts.add({"text": prompt});
    }

    if (imageFile != null) {
      final bytes = await imageFile.readAsBytes();
      final base64Image = base64Encode(bytes);
      parts.add({
        "inline_data": {
          "mime_type": "image/jpeg",
          "data": base64Image,
        }
      });
    }

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "contents": [
          {
            "role": "user",
            "parts": parts,
          }
        ]
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      String aiText = "No response from AI.";

      if (data['candidates'] != null &&
          data['candidates'].isNotEmpty &&
          data['candidates'][0]['content'] != null &&
          data['candidates'][0]['content']['parts'] != null &&
          data['candidates'][0]['content']['parts'].isNotEmpty) {
        aiText = data['candidates'][0]['content']['parts'][0]['text'] ?? aiText;
      }

      return MessageModel(text: aiText, isUser: false);
    } else {
      throw Exception("Error: ${response.statusCode} - ${response.body}");
    }
  }
}
