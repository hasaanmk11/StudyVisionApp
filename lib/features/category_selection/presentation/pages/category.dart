import 'package:app/core/constants/app_colors.dart';
import 'package:app/core/firebase/fire_store.dart';
import 'package:app/core/firebase/get_current_user_id.dart';

import 'package:app/core/widgets/app_main_button_style.dart';

import 'package:app/features/home/presentation/pages/homescreen/home_screen.dart';
import 'package:app/features/home/presentation/pages/profilescreen/cubits/notification_cubit/cubit/notification_cubit.dart';
import 'package:app/features/home/presentation/pages/profilescreen/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:app/core/widgets/app_bar.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CategorySelectionScreen extends StatefulWidget {
  final String userId;
  CategorySelectionScreen({super.key, required this.userId});

  @override
  State<CategorySelectionScreen> createState() =>
      _CategorySelectionScreenState();
}

class _CategorySelectionScreenState extends State<CategorySelectionScreen> {
  @override
  @override
  final ValueNotifier<String?> selectedCategory = ValueNotifier<String?>(null);

  final List<Map<String, dynamic>> categories = [
    {'name': 'Study', 'icon': Icons.menu_book},
    {'name': 'Coding', 'icon': Icons.code},
    {'name': 'Gaming', 'icon': Icons.videogame_asset},
    {'name': 'Fitness', 'icon': Icons.fitness_center},
    {'name': 'Music', 'icon': Icons.music_note},
    {'name': 'Movies', 'icon': Icons.movie},
    {'name': 'Art', 'icon': Icons.brush},
    {'name': 'Business', 'icon': Icons.work},
    {'name': 'General', 'icon': Icons.grid_view},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppBar(context, "Select Category"),
      backgroundColor: AppColors.mainBgColor,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Expanded(
              child: ValueListenableBuilder<String?>(
                valueListenable: selectedCategory,
                builder: (context, selectedValue, _) {
                  return GridView.builder(
                    itemCount: categories.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 16,
                      crossAxisSpacing: 16,
                      childAspectRatio: 1.6,
                    ),
                    itemBuilder: (context, index) {
                      final category = categories[index];
                      final isSelected = selectedValue == category['name'];

                      return GestureDetector(
                        onTap: () => selectedCategory.value = category['name'],
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? Colors.blueAccent
                                : Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: isSelected
                                  ? Colors.blueAccent
                                  : AppColors.appCommonCardColor,
                              width: 2,
                            ),
                            boxShadow: [
                              if (isSelected)
                                BoxShadow(
                                  color:
                                      Colors.blueAccent.withValues(alpha: 0.4),
                                  blurRadius: 8,
                                  offset: const Offset(0, 4),
                                ),
                            ],
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                category['icon'],
                                color:
                                    isSelected ? Colors.white : Colors.black87,
                                size: 32,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                category['name'],
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: isSelected
                                      ? Colors.white
                                      : Colors.black87,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
            InkWell(
              onTap: () async {
                await FireStore.fireStore
                    .collection("users")
                    .doc(widget.userId)
                    .update({"category": selectedCategory.value});
                Navigator.of(context).push(MaterialPageRoute(
                  builder: (context) => const HomeScreen(),
                ));
              },
              child: AppMainButtonStyle(
                  customButtonStyle: ProfileScreen.customButtonStyle,
                  text: "Select"),
            )
          ],
        ),
      ),
    );
  }
}
