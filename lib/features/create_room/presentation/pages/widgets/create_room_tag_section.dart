import 'package:app/core/constants/app_colors.dart';
import 'package:app/core/constants/size.dart';
import 'package:app/features/create_room/presentation/pages/widgets/Participants_card.dart';
import 'package:app/features/create_room/presentation/pages/widgets/settings_card.dart';
import 'package:flutter/material.dart';

class PrivacySection extends StatelessWidget {
  final ValueNotifier<String> privacy;
  final ValueNotifier<int> selectedParticipants;

  const PrivacySection({
    super.key,
    required this.privacy,
    required this.selectedParticipants,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: privacy,
      builder: (context, selectedPrivacy, _) {
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFF1C1C2E),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              buildSettingCard(
                icon: Icons.public,
                iconColor: AppColors.whiteColor,
                title: "Public",
                description: "Anyone can join this room",
                iconColorBg: Colors.green,
                isSelected: selectedPrivacy == "Public",
                onTap: () => privacy.value = "Public",
              ),
              buildSettingCard(
                icon: Icons.lock,
                iconColor: AppColors.whiteColor,
                title: "Private",
                description: "Only limited approval to join",
                iconColorBg: Colors.orangeAccent,
                isSelected: selectedPrivacy == "Private",
                onTap: () => privacy.value = "Private",
              ),
              buildSettingCard(
                icon: Icons.person_add_alt_1,
                iconColor: AppColors.whiteColor,
                title: "Invite Only",
                description: "Members need approval to join",
                iconColorBg: Colors.purpleAccent,
                isSelected: selectedPrivacy == "Invite Only",
                onTap: () => privacy.value = "Invite Only",
              ),
              AppSize.h16,
              ValueListenableBuilder<int>(
                valueListenable: selectedParticipants,
                builder: (context, count, _) =>
                    buildParticipantsCard(count, selectedParticipants),
              ),
            ],
          ),
        );
      },
    );
  }
}
