import 'package:app/features/create_room/presentation/pages/widgets/custom_tag_adding.dart';
import 'package:app/features/create_room/presentation/pages/widgets/tag_chip.dart';
import 'package:flutter/material.dart';

class TagsSection extends StatelessWidget {
  final List<String> availableTags;
  final ValueNotifier<List<String>> selectedTags;

  const TagsSection({
    super.key,
    required this.availableTags,
    required this.selectedTags,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<String>>(
      valueListenable: selectedTags,
      builder: (context, tags, _) {
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFF1C1C2E),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ...availableTags.map((tag) {
                final isSelected = tags.contains(tag);
                return GestureDetector(
                  onTap: () {
                    final updated = List<String>.from(tags);
                    isSelected ? updated.remove(tag) : updated.add(tag);
                    selectedTags.value = updated;
                  },
                  child: TagChip(tag: tag, isSelected: isSelected),
                );
              }),
              AddTagButton(
                onTagAdded: (newTag) {
                  if (newTag.isNotEmpty && !availableTags.contains(newTag)) {
                    availableTags.add(newTag);
                    selectedTags.value = List.from(selectedTags.value)
                      ..add(newTag);
                  }
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
