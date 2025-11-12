import 'dart:convert';
import 'package:app/core/constants/app_colors.dart';
import 'package:app/core/firebase/fire_store.dart';
import 'package:app/core/firebase/get_current_user_catogory.dart';
import 'package:app/features/study_materials/presentation/widgets/uploaded_image.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';

class UploadCard extends StatelessWidget {
  final Map<String, dynamic> data;
  final String docId;

  const UploadCard({required this.data, required this.docId, super.key});

  @override
  Widget build(BuildContext context) {
    final imageUrl = data["imageUrl"] ?? "";
    final title = data["title"] ?? "";
    final description = data["description"] ?? "";
    final date = data["date"] ?? "";
    final category = data["category"] ?? "";

    final formattedDate =
        DateFormat('dd MMM yyyy, hh:mm a').format(DateTime.parse(date));

    return InkWell(
      onTap: () =>
          showDetailsBottomSheet(context, imageUrl, title, description),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.balckColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
        ),
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            UploadImage(imageUrl: imageUrl),
            const SizedBox(height: 6),

            // Title
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),

            const SizedBox(height: 4),

            // Description
            Text(
              description,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.7),
                fontSize: 12,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),

            const SizedBox(height: 5),

            // Date
            Text(
              "Uploaded: $formattedDate",
              style: const TextStyle(
                color: Colors.white54,
                fontSize: 10,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),

            const SizedBox(height: 8),

            // Actions
            buildActions(context, category),
          ],
        ),
      ),
    );
  }

  Widget buildActions(BuildContext context, String category) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(child: buildCategoryChip(category)),
        Row(
          children: [
            smallButton(
              icon: Icons.edit,
              label: "Edit",
              color: Colors.blueAccent,
              onTap: () => onEdit(context, data["imageUrl"] ?? ""),
            ),
            const SizedBox(width: 8),
            smallButton(
              icon: Icons.delete,
              label: "Delete",
              color: Colors.redAccent,
              onTap: () => onDelete(context, docId),
            ),
          ],
        ),
      ],
    );
  }

  Widget buildCategoryChip(String category) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.purple,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        category,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 10,
          fontWeight: FontWeight.w600,
        ),
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  Widget smallButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Icon(icon, color: color, size: 18),
    );
  }

  void showDetailsBottomSheet(
      BuildContext context, String imageUrl, String title, String description) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.black,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.8,
        padding: const EdgeInsets.only(bottom: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              imageUrl,
              height: 300,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Text(
                  description,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.8),
                    fontSize: 16,
                    height: 1.4,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void onEdit(BuildContext context, final String image) async {
    final titleController = TextEditingController(text: data["title"] ?? "");
    final descriptionController =
        TextEditingController(text: data["description"] ?? "");

    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.black,
      builder: (context) {
        return EditMaterialSheet(
          docId: docId,
          titleController: titleController,
          descriptionController: descriptionController,
          image: image,
        );
      },
    );
  }

  Future<void> onDelete(BuildContext context, String id) async {
    final bool? confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Delete Material"),
        content: const Text(
          "Are you sure you want to delete this material?",
          style: TextStyle(color: AppColors.whiteColor),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text(
              "Delete",
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );

    if (confirm == true) {
      try {
        final userCategory = await GetCurrentUserCatogory.GetUserCategory();
        await FireStore.fireStore
            .collection("study_material")
            .doc(userCategory)
            .collection("study_material")
            .doc(id)
            .delete();

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Material deleted successfully.")),
        );
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error deleting: $e")),
        );
      }
    }
  }
}

class EditMaterialSheet extends StatelessWidget {
  final TextEditingController titleController;
  final TextEditingController descriptionController;
  final String docId;
  final String image;

  const EditMaterialSheet({
    super.key,
    required this.docId,
    required this.titleController,
    required this.descriptionController,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        top: 20,
        left: 16,
        right: 16,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              "Edit Material",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 16),
            InkWell(
              onTap: () => updateImage(context, docId),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: Image.network(
                  image,
                  width: 100,
                  height: 100,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 10),
            buildTextField(titleController, "Title"),
            const SizedBox(height: 12),
            buildTextField(descriptionController, "Description", maxLines: 4),
            const SizedBox(height: 16),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                padding:
                    const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
              ),
              onPressed: () => saveChanges(context),
              child: const Text(
                "Save Changes",
                style: TextStyle(color: Colors.white),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget buildTextField(TextEditingController controller, String label,
      {int maxLines = 1}) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white70),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.3)),
        ),
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Colors.purple),
        ),
      ),
    );
  }

  Future<void> saveChanges(BuildContext context) async {
    final newTitle = titleController.text.trim();
    final newDescription = descriptionController.text.trim();

    if (newTitle.isEmpty || newDescription.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all fields.")),
      );
      return;
    }

    try {
      final userCategory = await GetCurrentUserCatogory.GetUserCategory();
      await FireStore.fireStore
          .collection("study_material")
          .doc(userCategory)
          .collection("study_material")
          .doc(docId)
          .update({
        "title": newTitle,
        "description": newDescription,
        "updatedAt": DateTime.now().toIso8601String(),
      });

      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Material updated successfully.")),
      );
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Error updating: $e")));
    }
  }

  Future<void> updateImage(BuildContext context, String docId) async {
    const cloudinaryUrl =
        'https://api.cloudinary.com/v1_1/dlukfsq8y/image/upload';
    const uploadPreset = 'study_materials';

    try {
      final picker = ImagePicker();
      final pickedFile = await picker.pickImage(source: ImageSource.gallery);

      if (pickedFile == null) {
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text("No image selected.")));
        return;
      }

      final request = http.MultipartRequest('POST', Uri.parse(cloudinaryUrl));
      request.files
          .add(await http.MultipartFile.fromPath('file', pickedFile.path));
      request.fields['upload_preset'] = uploadPreset;

      final response = await request.send();
      final resStr = await response.stream.bytesToString();

      if (response.statusCode != 200) {
        throw Exception('Cloudinary upload failed: $resStr');
      }

      final imageUrl = json.decode(resStr)['secure_url'];

      final userCategory = await GetCurrentUserCatogory.GetUserCategory();
      await FireStore.fireStore
          .collection('study_material')
          .doc(userCategory)
          .collection("study_material")
          .doc(docId)
          .update({
        "imageUrl": imageUrl,
        "updatedAt": DateTime.now().toIso8601String(),
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Image updated successfully!")),
      );
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Error updating image: $e")));
    }
  }
}
