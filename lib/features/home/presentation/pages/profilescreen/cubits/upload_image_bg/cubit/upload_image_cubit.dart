import 'dart:convert';
import 'dart:io';

import 'package:app/core/constants/cloudinary_name.dart';
import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:meta/meta.dart';
import 'package:http/http.dart' as http;

part 'upload_image_state.dart';

class UploadImageCubit extends Cubit<UploadImageState> {
  UploadImageCubit() : super(UploadImageInitial());

  final ImagePicker _picker = ImagePicker();

  Future<void> pickAndUploadImage(ImageSource source) async {
    try {
      emit(UploadImageUploading());
      final XFile? pickedFile =
          await _picker.pickImage(source: source, imageQuality: 80);

      if (pickedFile == null) {
        emit(UploadImageError("No image selected"));
        return;
      }

      final file = File(pickedFile.path);
      final cloudUrl = await _uploadToCloudinary(file);
      await _uploadToFirebase(cloudUrl);

      emit(UploadImageUploaded(cloudUrl));
    } catch (e) {
      emit(UploadImageError(e.toString()));
    }
  }

  Future<String> _uploadToCloudinary(File file) async {
    final uri = Uri.parse(
        "https://api.cloudinary.com/v1_1/${CloudinaryName.name}/image/upload");

    var request = http.MultipartRequest('POST', uri);
    request.files.add(await http.MultipartFile.fromPath('file', file.path));
    request.fields['upload_preset'] = "upload_chat_bg_image";

    final response = await request.send();
    final responseBody = await response.stream.bytesToString();

    if (response.statusCode == 200) {
      final data = json.decode(responseBody);
      return data['secure_url'];
    } else {
      throw Exception("Cloudinary upload failed: ${response.reasonPhrase}");
    }
  }

  Future<void> _uploadToFirebase(String imageUrl) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw Exception("User not logged in");

    await FirebaseFirestore.instance
        .collection("users")
        .doc(user.uid)
        .update({"user_chat_screen_gb": imageUrl});
  }

  void setImageFromCache(String imageUrl) {
    emit(UploadImageUploaded(imageUrl));
  }
}
