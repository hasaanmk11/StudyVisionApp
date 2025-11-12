import 'package:app/features/home/presentation/pages/profilescreen/cubits/upload_image_bg/cubit/upload_image_cubit.dart';
import 'package:app/features/home/presentation/pages/profilescreen/widgets/upload_image_pop_up.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:app/core/constants/app_colors.dart';
import 'package:app/features/home/presentation/pages/profilescreen/widgets/settings_card.dart';
import 'package:app/features/home/presentation/pages/profilescreen/widgets/logout.dart';
import 'package:app/features/home/presentation/pages/profilescreen/cubits/notification_cubit/cubit/notification_cubit.dart';

class SettingsWidget extends StatefulWidget {
  const SettingsWidget({
    super.key,
    required this.customSubheadStyle,
    required this.customButtonStyle,
  });

  final TextStyle customSubheadStyle;
  final TextStyle customButtonStyle;

  @override
  State<SettingsWidget> createState() => _SettingsWidgetState();
}

class _SettingsWidgetState extends State<SettingsWidget> {
  final ValueNotifier<bool> isNotificationOn = ValueNotifier<bool>(false);

  @override
  void initState() {
    super.initState();
    loadNotificationSetting();
  }

  Future<void> loadNotificationSetting() async {
    final result = await NotificationCubit().GetisNotificationEN();
    isNotificationOn.value = result;
  }

  void _triggerImageUpload(BuildContext context) async {
    final uploadCubit = context.read<UploadImageCubit>();

    showImagePickerSheet(context, uploadCubit);
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<UploadImageCubit, UploadImageState>(
      listener: (context, state) {
        if (state is UploadImageUploading) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Uploading image...')),
          );
        } else if (state is UploadImageUploaded) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Image uploaded successfully!')),
          );
        } else if (state is UploadImageError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error: ${state.message}')),
          );
        }
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.appCommonCardColor,
          border:
              Border.all(color: AppColors.whiteColor.withValues(alpha: 0.1)),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.settings_outlined,
                    color: AppColors.profileIconsColor, size: 24),
                const SizedBox(width: 12),
                Text('Settings', style: widget.customSubheadStyle),
              ],
            ),
            const SizedBox(height: 16),
            ValueListenableBuilder<bool>(
              valueListenable: isNotificationOn,
              builder: (context, value, _) {
                return SettingRow(
                  icon: Icons.notifications_outlined,
                  label: 'Notifications',
                  trailing: Switch(
                    value: value,
                    activeThumbColor: Colors.green,
                    onChanged: (newValue) async {
                      isNotificationOn.value = newValue;
                      NotificationCubit().isNotificationEN(newValue);
                    },
                  ),
                  onTap: () {},
                );
              },
            ),
            const SizedBox(height: 5),
            SettingRow(
              icon: Icons.image,
              label: 'Upload Chat Background Image',
              trailing: const Icon(Icons.arrow_forward_ios,
                  size: 16, color: AppColors.customTextDark),
              onTap: () => _triggerImageUpload(context),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: InkWell(
                onTap: () => showLogoutDialog(context),
                child: Row(
                  children: [
                    const Icon(Icons.logout_outlined,
                        color: AppColors.customRedAccent, size: 20),
                    const SizedBox(width: 8),
                    Text(
                      'Logout',
                      style: widget.customButtonStyle.copyWith(
                        color: AppColors.customRedAccent,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
