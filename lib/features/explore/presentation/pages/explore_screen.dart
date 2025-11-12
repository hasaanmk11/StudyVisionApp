import 'dart:developer';
import 'package:app/core/constants/app_colors.dart';
import 'package:app/core/constants/get_user_category.dart';
import 'package:app/core/firebase/fire_store.dart';

import 'package:app/core/widgets/app_bar.dart';
import 'package:app/core/widgets/explore_key_filters.dart';
import 'package:app/features/explore/presentation/pages/widgets/filter_chips.dart';
import 'package:app/features/explore/presentation/pages/widgets/groups_list.dart';
import 'package:app/features/explore/presentation/pages/widgets/search_bar.dart';

import 'package:flutter/material.dart';

class ExploreGroupsScreen extends StatefulWidget {
  const ExploreGroupsScreen({super.key});

  @override
  State<ExploreGroupsScreen> createState() => _ExploreGroupsScreenState();
}

class _ExploreGroupsScreenState extends State<ExploreGroupsScreen> {
  final ValueNotifier<List<Map<String, dynamic>>> groupsNotifier =
      ValueNotifier([]);
  final ValueNotifier<String> selectedFilterNotifier =
      ValueNotifier<String>("All");

  String? userCategory;

  @override
  void initState() {
    super.initState();
    _initializeUserCategory();
  }

  Future<void> _initializeUserCategory() async {
    userCategory = await GetUserCategory.getUserCategory();

    await getPublicRooms();
  }

  Future<void> getPublicRooms([String? key]) async {
    try {
      final querySnapshot = await FireStore.fireStore.collection("rooms").get();

      final publicRooms = querySnapshot.docs.map((doc) => doc.data()).where(
        (data) {
          final isPublic =
              data["privacy"]?.toString().toLowerCase() == "public";

          final matchesSearch = key == null ||
              key.isEmpty ||
              (data["roomName"] ?? "")
                  .toString()
                  .toLowerCase()
                  .contains(key.toLowerCase());

          final tags = (data["tags"] ?? []) as List<dynamic>;
          final selectedFilter = selectedFilterNotifier.value.toLowerCase();

          bool matchesTag = false;

          if (selectedFilter == "all") {
            matchesTag = userCategory == null ||
                tags
                    .map((t) => t.toString().toLowerCase())
                    .contains(userCategory!.toLowerCase());
          } else {
            matchesTag = tags
                .map((t) => t.toString().toLowerCase())
                .contains(selectedFilter);
          }

          return isPublic && matchesSearch && matchesTag;
        },
      ).toList();

      groupsNotifier.value = publicRooms;
    } catch (e) {
      log("Error fetching rooms: $e");
    }
  }

  void onFilterSelected(String selected) {
    selectedFilterNotifier.value = selected;
    getPublicRooms();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.mainScreensColor,
      appBar: buildAppBar(context, "Explore Groups"),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SearchBarExplorer(onSearch: getPublicRooms),
            const SizedBox(height: 16),
            ValueListenableBuilder<String>(
              valueListenable: selectedFilterNotifier,
              builder: (context, selectedFilter, _) {
                return FilterChips(
                  filters: ExploreKeyFilters.explorerFilters,
                  selectedFilter: selectedFilter,
                  onSelected: onFilterSelected,
                );
              },
            ),
            const SizedBox(height: 16),
            GroupsList(groupsNotifier: groupsNotifier),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    groupsNotifier.dispose();
    selectedFilterNotifier.dispose();
    super.dispose();
  }
}
