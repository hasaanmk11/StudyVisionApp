import 'dart:io';
import 'package:app/core/constants/app_colors.dart';
import 'package:app/core/firebase/get_current_user_id.dart';
import 'package:app/core/widgets/app_bar.dart';
import 'package:app/features/study_materials/data/model/meterial_model.dart';
import 'package:app/features/study_materials/presentation/blocs/bloc/bloc_bloc.dart';
import 'package:app/features/study_materials/presentation/blocs/get_materials/bloc/get_materials_bloc.dart';
import 'package:app/features/study_materials/presentation/pages/my_uploads.dart';
import 'package:app/features/study_materials/presentation/widgets/material_dtls.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class StudyMaterialsScreen extends StatefulWidget {
  StudyMaterialsScreen({super.key});

  @override
  State<StudyMaterialsScreen> createState() => _StudyMaterialsScreenState();
}

class _StudyMaterialsScreenState extends State<StudyMaterialsScreen> {
  final picker = ImagePicker();

  final titleController = TextEditingController();
  final descController = TextEditingController();
  final customSubjectController = TextEditingController();

  final ValueNotifier<File?> selectedImageNotifier = ValueNotifier<File?>(null);
  final ValueNotifier<String?> selectedTagNotifier =
      ValueNotifier<String?>(null);

  final TextEditingController searchController = TextEditingController();
  final ValueNotifier<String> searchQueryNotifier = ValueNotifier<String>("");

  @override
  void initState() {
    super.initState();
    context.read<GetMaterialsBloc>().add(LoadMaterialsEvent());
  }

  Future<void> _pickImage() async {
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) selectedImageNotifier.value = File(picked.path);
  }

  void _showAddMaterialSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.balckColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      isScrollControlled: true,
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            left: 16,
            right: 16,
            top: 24,
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    height: 4,
                    width: 50,
                    decoration: BoxDecoration(
                      color: Colors.grey[700],
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  "Add Study Material",
                  style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 18),
                ),
                const SizedBox(height: 20),
                ValueListenableBuilder<File?>(
                  valueListenable: selectedImageNotifier,
                  builder: (context, file, _) {
                    return GestureDetector(
                      onTap: _pickImage,
                      child: Container(
                        height: 140,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.grey[900],
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.white24),
                        ),
                        child: file == null
                            ? const Center(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(Icons.image,
                                        color: Colors.white54, size: 40),
                                    SizedBox(height: 8),
                                    Text("Tap to upload image",
                                        style:
                                            TextStyle(color: Colors.white54)),
                                  ],
                                ),
                              )
                            : ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.file(
                                  file,
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                ),
                              ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: titleController,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    labelText: 'Title',
                    labelStyle: const TextStyle(color: Colors.white70),
                    filled: true,
                    fillColor: Colors.grey[900],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: descController,
                  style: const TextStyle(color: Colors.white),
                  maxLines: 3,
                  decoration: InputDecoration(
                    labelText: 'Description',
                    labelStyle: const TextStyle(color: Colors.white70),
                    filled: true,
                    fillColor: Colors.grey[900],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                ValueListenableBuilder<String?>(
                  valueListenable: selectedTagNotifier,
                  builder: (context, selectedTag, _) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        DropdownButtonFormField<String>(
                          dropdownColor: Colors.grey[900],
                          style: const TextStyle(color: Colors.white),
                          decoration: InputDecoration(
                            labelText: 'Select Tag',
                            labelStyle: const TextStyle(color: Colors.white70),
                            filled: true,
                            fillColor: Colors.grey[900],
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                          ),
                          initialValue: selectedTag != null &&
                                  customSubjectController.text.isEmpty
                              ? selectedTag
                              : null,
                          items: const [
                            DropdownMenuItem(
                                value: 'History', child: Text('History')),
                            DropdownMenuItem(
                                value: 'Math', child: Text('Math')),
                            DropdownMenuItem(
                                value: 'Science', child: Text('Science')),
                            DropdownMenuItem(
                                value: 'English', child: Text('English')),
                          ],
                          onChanged: (value) {
                            if (value != null) {
                              selectedTagNotifier.value = value;
                              customSubjectController.clear();
                            }
                          },
                        ),
                        const SizedBox(height: 12),
                        TextField(
                          controller: customSubjectController,
                          style: const TextStyle(color: Colors.white),
                          decoration: InputDecoration(
                            labelText: 'Or add custom subject',
                            labelStyle: const TextStyle(color: Colors.white70),
                            filled: true,
                            fillColor: Colors.grey[900],
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.purple,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      final title = titleController.text.trim();
                      final description = descController.text.trim();
                      final category = customSubjectController.text.isNotEmpty
                          ? customSubjectController.text.trim()
                          : selectedTagNotifier.value?.trim();

                      if (title.isEmpty ||
                          description.isEmpty ||
                          category == null ||
                          category.isEmpty) {
                        Navigator.of(context).pop();

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Please fill all fields',
                              style: TextStyle(color: AppColors.whiteColor),
                            ),
                            backgroundColor: Colors.red,
                          ),
                        );
                        return;
                      }

                      final datas = MaterialModel(
                          title: title,
                          description: description,
                          category: category,
                          imageUrl: null,
                          date: DateTime.now().toString(),
                          createdUserId: GetCurrentUserId.currentUserId);

                      context.read<SendMaterialBloc>().add(
                            SendMaterialEvent(
                              model: datas,
                              imageFile: selectedImageNotifier.value,
                            ),
                          );

                      Navigator.of(context).pop();
                    },
                    child: const Text(
                      "Add Material",
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.mainBgColor,
      appBar: buildAppBar(context, "Study Materials"),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.balckColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: TextField(
                      controller: searchController,
                      style: const TextStyle(color: Colors.white),
                      onChanged: (value) =>
                          searchQueryNotifier.value = value.toLowerCase(),
                      decoration: const InputDecoration(
                        hintText: 'Search materials...',
                        hintStyle: TextStyle(color: Colors.white70),
                        prefixIcon: Icon(Icons.search, color: Colors.white70),
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                InkWell(
                  onTap: () => Navigator.of(context).push(MaterialPageRoute(
                    builder: (context) => const MyUploads(),
                  )),
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.purple,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      "My Uploads",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 10,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            
            Expanded(
              child: ValueListenableBuilder<String>(
                valueListenable: searchQueryNotifier,
                builder: (context, query, _) {
                  return BlocBuilder<GetMaterialsBloc, GetMaterialsState>(
                    builder: (context, state) {
                      if (state is GetMaterialsLoading) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (state is GetMaterialsLoaded) {
                        final filtered = state.materials.where((item) {
                          final q = query.trim();
                          if (q.isEmpty) return true;
                          return item.title.toLowerCase().contains(q) ||
                              item.description.toLowerCase().contains(q) ||
                              (item.category?.toLowerCase().contains(q) ??
                                  false);
                        }).toList();

                        if (filtered.isEmpty) {
                          return const Center(
                            child: Text(
                              "No materials found",
                              style: TextStyle(color: Colors.white),
                            ),
                          );
                        }

                        return GridView.builder(
                          itemCount: filtered.length,
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: 0.7,
                            mainAxisSpacing: 16,
                            crossAxisSpacing: 16,
                          ),
                          itemBuilder: (context, index) {
                            final item = filtered[index];
                            final isLocal = item.imageUrl != null &&
                                item.imageUrl!.startsWith('/');
                            return MaterialDtls(item: item, isLocal: isLocal);
                          },
                        );
                      } else if (state is GetMaterialsError) {
                        return Center(
                          child: Text(
                            state.message,
                            style: const TextStyle(color: Colors.red),
                          ),
                        );
                      } else {
                        return const SizedBox.shrink();
                      }
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.purple,
        onPressed: () => _showAddMaterialSheet(context),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
