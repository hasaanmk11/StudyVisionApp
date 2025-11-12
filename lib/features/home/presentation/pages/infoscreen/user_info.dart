import 'dart:convert';

import 'dart:io';

import 'package:app/core/constants/cloudinary_name.dart';
import 'package:app/core/constants/create_rooms_listerns.dart';
import 'package:app/features/category_selection/presentation/pages/category.dart';

import 'package:app/features/home/presentation/pages/infoscreen/widgets/description.dart';
import 'package:app/features/home/presentation/pages/infoscreen/widgets/gender_section.dart';
import 'package:app/features/home/presentation/pages/infoscreen/widgets/image_picker.dart';
import 'package:app/features/home/presentation/pages/infoscreen/widgets/save_profile.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;

class UserInfoPage extends StatelessWidget {
  UserInfoPage({super.key});

  final ValueNotifier<File?> imageNotifier = ValueNotifier(null);
  final ValueNotifier<String> _descriptionNotifier = ValueNotifier('');
  final ValueNotifier<String> _genderNotifier = ValueNotifier('Female');

  final ImagePicker _picker = ImagePicker();

  Future<void> pickImage(ImageSource source) async {
    final XFile? pickedFile = await _picker.pickImage(
      source: source,
      imageQuality: 80,
    );
    if (pickedFile != null) {}
    final file = File(pickedFile!.path);
    imageNotifier.value = file;

    final uri = Uri.parse(
        "https://api.cloudinary.com/v1_1/${CloudinaryName.name}/image/upload");

    var request = http.MultipartRequest('POST', uri);
    request.files.add(await http.MultipartFile.fromPath('file', file.path));
    request.fields['upload_preset'] = "user_prfile_image";

    final response = await request.send();
    final responseBody = await response.stream.bytesToString();

    if (response.statusCode == 200) {
      final data = json.decode(responseBody);
      CreateRoomsListerns.uploadedImageInCloud.value = data['secure_url'];
    }
  }

  Future<void> _uploadToFirebase(BuildContext context) async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("User not logged in!")),
        );
        return;
      }

      await FirebaseFirestore.instance.collection("users").doc(user.uid).set({
        'id': user.uid,
        'name': user.displayName ?? "",
        'email': user.email ?? '',
        "description": _descriptionNotifier.value,
        "gender": _genderNotifier.value,
        "imageUrl": CreateRoomsListerns.uploadedImageInCloud.value.toString(),
        "createdAt": FieldValue.serverTimestamp(),
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profile uploaded successfully!')),
      );

      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(
            builder: (context) => CategorySelectionScreen(
                  userId: user.uid,
                )),
        (route) => false,
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }
  }

  void _showPickerOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.grey.shade900,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library, color: Colors.white),
              title: const Text(
                "Gallery",
                style: TextStyle(color: Colors.white),
              ),
              onTap: () {
                Navigator.of(context).pop();
                pickImage(ImageSource.gallery);
              },
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt, color: Colors.white),
              title: const Text(
                "Camera",
                style: TextStyle(color: Colors.white),
              ),
              onTap: () {
                Navigator.of(context).pop();
                pickImage(ImageSource.camera);
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        centerTitle: true,
        title: Text(
          "Add Profile",
          style: GoogleFonts.poppins(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              ProfileImagePicker(
                imageNotifier: imageNotifier,
                onTap: () => _showPickerOptions(context),
              ),
              const SizedBox(height: 20),
              DescriptionField(descriptionNotifier: _descriptionNotifier),
              const SizedBox(height: 20),
              GenderDropdown(genderNotifier: _genderNotifier),
              const SizedBox(height: 30),
              SaveProfileButton(onTap: () => _uploadToFirebase(context)),
            ],
          ),
        ),
      ),
    );
  }
}
