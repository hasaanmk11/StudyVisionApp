import 'package:app/core/firebase/get_current_user_id.dart';
import 'package:app/features/study_materials/presentation/widgets/upload_card.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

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
