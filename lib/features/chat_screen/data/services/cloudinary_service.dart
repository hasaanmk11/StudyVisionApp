import 'dart:io';
import 'package:http/http.dart' as http;
import 'dart:convert';

class CloudinaryService {
  final String cloudName = "dlukfsq8y";
  final String uploadPreset = "audio_upload";
  final String apiKey = "781493535872662";

  
  Future<String?> uploadAudio(File file) async {
    final uri =
        Uri.parse("https://api.cloudinary.com/v1_1/$cloudName/raw/upload");

    var request = http.MultipartRequest('POST', uri);
    request.files.add(await http.MultipartFile.fromPath('file', file.path));
    request.fields['upload_preset'] = uploadPreset;

    final response = await request.send();
    final responseBody = await response.stream.bytesToString();

    if (response.statusCode == 200) {
      final data = json.decode(responseBody);
      return data['secure_url'];
    } else {
      print("Cloudinary audio upload failed: ${response.statusCode}, $responseBody");
      return null;
    }
  }

  
  Future<String?> uploadImage(File file) async {
    final uri =
        Uri.parse("https://api.cloudinary.com/v1_1/$cloudName/image/upload");

    var request = http.MultipartRequest('POST', uri);
    request.files.add(await http.MultipartFile.fromPath('file', file.path));
    request.fields['upload_preset'] = "image_upload"; 

    final response = await request.send();
    final responseBody = await response.stream.bytesToString();

    if (response.statusCode == 200) {
      final data = json.decode(responseBody);
      return data['secure_url'];
    } else {
      print("Cloudinary image upload failed: ${response.statusCode}, $responseBody");
      return null;
    }
  }
}
