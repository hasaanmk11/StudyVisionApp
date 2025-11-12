import 'package:app/features/explore/presentation/pages/widgets/grouop_card.dart';
import 'package:flutter/material.dart';

class GroupsList extends StatelessWidget {
  final ValueNotifier<List<Map<String, dynamic>>> groupsNotifier;
  const GroupsList({required this.groupsNotifier});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ValueListenableBuilder<List<Map<String, dynamic>>>(
        valueListenable: groupsNotifier,
        builder: (context, groups, _) {
          if (groups.isEmpty) {
            return const Center(
              child: Text(
                "No public groups found",
                style: TextStyle(color: Colors.grey),
              ),
            );
          }

          return ListView.builder(
            itemCount: groups.length,
            itemBuilder: (context, index) {
              final group = groups[index];
            
              return GroupCard(group: group);
            },
          );
        },
      ),
    );
  }
}
