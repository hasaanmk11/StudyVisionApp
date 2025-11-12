import 'dart:io';
import 'package:app/core/firebase/fire_store.dart';
import 'package:app/core/firebase/get_current_user_id.dart';
import 'package:app/features/study_materials/data/model/meterial_model.dart';

import 'package:http/http.dart' as http;
import 'dart:convert';

class SendMaterialDatasource {
  SendMaterialDatasource();

  Future<void> sendMaterialsToFirebase(
      MaterialModel model, File? imageFile) async {
    String? imageUrl = model.imageUrl;

    const String cloudinaryUploadUrl =
        'https://api.cloudinary.com/v1_1/dlukfsq8y/image/upload';
    const String cloudinaryUploadPreset = 'study_materials';

    try {
      if (imageFile != null) {
        final request = http.MultipartRequest(
          'POST',
          Uri.parse(cloudinaryUploadUrl),
        );
        request.files
            .add(await http.MultipartFile.fromPath('file', imageFile.path));
        request.fields['upload_preset'] = cloudinaryUploadPreset;

        final response = await request.send();
        final resStr = await response.stream.bytesToString();

        if (response.statusCode == 200) {
          final resJson = json.decode(resStr);
          imageUrl = resJson['secure_url'];
        } else {
          throw Exception('Cloudinary upload failed: $resStr');
        }
      }

      final userSnapshot = await FireStore.fireStore
          .collection("users")
          .doc(GetCurrentUserId.currentUserId)
          .get();

      final userData = userSnapshot.data();
      final userCategory = userData?['category'] ?? 'general';

      await FireStore.fireStore
          .collection('study_material')
          .doc(userCategory)
          .collection("study_material")
          .add({
        'title': model.title,
        'description': model.description,
        'category': model.category,
        'imageUrl': imageUrl ?? '',
        'date': model.date,
        "createdUserId": model.createdUserId
      });
    } catch (e, st) {
      print('🔥 Error in sendMaterialsToFirebase: $e');
      print(st);
      rethrow;
    }
  }

  Future<List<MaterialModel>> getMaterialsFromFirebase() async {
    try {
      final userSnapshot = await FireStore.fireStore
          .collection("users")
          .doc(GetCurrentUserId.currentUserId)
          .get();

      final userData = userSnapshot.data();
      final userCategory = userData?['category'] ?? 'general';

      final snapshot = await FireStore.fireStore
          .collection('study_material')
          .doc(userCategory)
          .collection('study_material')
          .orderBy('date', descending: true)
          .get();

      return snapshot.docs
          .map((doc) => MaterialModel.fromMap(doc.data()))
          .toList();
    } catch (e, st) {
      print('🔥 Error fetching materials: $e');
      print(st);
      rethrow;
    }
  }
}



