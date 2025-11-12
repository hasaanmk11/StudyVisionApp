import 'package:app/core/constants/get_user_category.dart';
import 'package:app/core/firebase/get_current_user_id.dart';
import 'package:app/features/study_materials/presentation/widgets/upload_card.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import 'package:app/core/constants/app_colors.dart';
import 'package:app/core/widgets/app_bar.dart';

class MyUploads extends StatelessWidget {
  const MyUploads({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String>(
      future: GetUserCategory.getUserCategory(),
      builder: (context, categorySnapshot) {
        if (categorySnapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
              body: Center(child: CircularProgressIndicator()));
        }

        if (categorySnapshot.hasError || !categorySnapshot.hasData) {
          return const Scaffold(
            body: Center(
              child: Text("Error loading category",
                  style: TextStyle(color: Colors.red)),
            ),
          );
        }

        final category = categorySnapshot.data!;
        final materialsRef = FirebaseFirestore.instance
            .collection("study_material")
            .doc(category)
            .collection("study_material");

        return Scaffold(
          backgroundColor: AppColors.mainBgColor,
          appBar: buildAppBar(context, "My Uploads"),
          body: UploadsStream(materialsRef: materialsRef),
        );
      },
    );
  }
}

class UploadsStream extends StatelessWidget {
  final CollectionReference materialsRef;

  const UploadsStream({required this.materialsRef});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot>(
      stream: materialsRef
          .where("createdUserId", isEqualTo: GetCurrentUserId.currentUserId)
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          print("❌ Firestore error: ${snapshot.error}");
          return const Center(
            child: Text("Error loading uploads",
                style: TextStyle(color: Colors.red)),
          );
        }

        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return const Center(
            child: Text("No uploads found",
                style: TextStyle(color: Colors.white70)),
          );
        }

        final uploads = snapshot.data!.docs;

        return GridView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: uploads.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 0.7,
          ),
          itemBuilder: (context, index) {
            final data = uploads[index].data() as Map<String, dynamic>;

            return UploadCard(
              data: data,
              docId: uploads[index].id,
            );
          },
        );
      },
    );
  }
}
