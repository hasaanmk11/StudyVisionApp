import 'package:app/core/constants/app_base_text_style.dart';
import 'package:app/core/constants/app_colors.dart';
import 'package:app/core/widgets/app_main_button_style.dart';

import 'package:app/features/home/presentation/pages/infoscreen/user_info.dart';
import 'package:app/features/home/presentation/pages/profilescreen/bloc/profile_bloc_bloc.dart';
import 'package:app/features/home/presentation/pages/profilescreen/cubits/cretaed_rooms_cubit/cubit/created_room_cubit.dart';
import 'package:app/features/home/presentation/pages/profilescreen/cubits/get_bg_image/cubit/get_chat_bg_cubit_cubit.dart';

import 'package:app/features/home/presentation/pages/profilescreen/cubits/total_joined_room/cubit/total_joined_room_cubit.dart';
import 'package:app/features/home/presentation/pages/profilescreen/widgets/row_card.dart';
import 'package:app/features/home/presentation/pages/profilescreen/widgets/settings_section.dart';
import 'package:app/features/home/presentation/pages/profilescreen/widgets/status_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static TextStyle customHeadlineStyle = GoogleFonts.poppins(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: AppColors.customTextLight,
  );

  static TextStyle customSubheadStyle = GoogleFonts.poppins(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.customTextLight,
  );

  static TextStyle customBodyStyle = GoogleFonts.poppins(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.customTextLight,
  );

  static TextStyle customCaptionStyle = GoogleFonts.poppins(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: AppColors.customTextDark,
  );

  static TextStyle customButtonStyle = GoogleFonts.poppins(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.customTextLight,
  );

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProfileBlocBloc>().add(GetUserInfo());

      context.read<TotalJoinedRoomCubit>().getTotalJoinedRooms();
      context.read<GetChatBgCubitCubit>().getChatBackground();
      context.read<CreatedRoomCubit>().getTotalCreatedRooms();
    });

    return Scaffold(
      backgroundColor: AppColors.balckColor,
      appBar: AppBar(
        backgroundColor: AppColors.textFieldcolor,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: Text("Profile", style: AppBaseTextStyle.customHeadlineStyle),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Stack(
                  children: [
                    BlocConsumer<ProfileBlocBloc, ProfileBlocState>(
                      listener: (context, state) {
                        if (state is ProfileBlocError) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(state.message)),
                          );
                        }
                      },
                      builder: (context, state) {
                        if (state is ProfileBlocLoading) {
                          return const CircularProgressIndicator();
                        }

                        if (state is ProfileBlocLoaded) {
                          final user = state.user;

                          return Column(
                            children: [
                              CircleAvatar(
                                radius: 40,
                                backgroundImage:
                                    NetworkImage(user.image.toString()),
                              ),
                              const SizedBox(height: 16),
                              Text(user.name, style: customHeadlineStyle),
                              const SizedBox(height: 4),
                              Text(user.email, style: customCaptionStyle),
                              const SizedBox(height: 8),
                              if (user.description != null)
                                Text(
                                  user.description!,
                                  textAlign: TextAlign.center,
                                  style: customBodyStyle,
                                ),
                              const SizedBox(height: 16),
                              InkWell(
                                onTap: () => Navigator.of(context)
                                    .push(MaterialPageRoute(
                                  builder: (context) => UserInfoPage(),
                                )),
                                child: SizedBox(
                                  width: double.infinity,
                                  child: AppMainButtonStyle(
                                    icon: const Icon(Icons.edit),
                                    customButtonStyle: customButtonStyle,
                                    text: "Edit Profile",
                                  ),
                                ),
                              ),
                            ],
                          );
                        }

                        return Column(
                          children: [
                            const SizedBox(height: 16),
                            ElevatedButton(
                              onPressed: () {
                                context
                                    .read<ProfileBlocBloc>()
                                    .add(GetUserInfo());
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.customAccentColor,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: Text(
                                'Fetch Profile',
                                style: customButtonStyle,
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.appCommonCardColor,
                  border: Border.all(
                    color: AppColors.whiteColor.withValues(alpha: 0.1),
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: BlocBuilder<ProfileBlocBloc, ProfileBlocState>(
                  builder: (context, state) {
                    if (state is ProfileBlocLoaded) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(
                                Icons.person_outline,
                                color: AppColors.profileIconsColor,
                                size: 24,
                              ),
                              const SizedBox(width: 12),
                              Text('Personal Info', style: customSubheadStyle),
                            ],
                          ),
                          const SizedBox(height: 16),
                          InfoRow(
                            icon: Icons.email_outlined,
                            label: 'Email',
                            value: state.user.email,
                          ),
                          const SizedBox(height: 12),
                          InfoRow(
                            icon: Icons.person,
                            label: 'Gender',
                            value: state.user.gender!,
                          ),
                        ],
                      );
                    }
                    return const SizedBox();
                  },
                ),
              ),
              const SizedBox(height: 24),
              StatusWidget(customSubheadStyle: customSubheadStyle),
              const SizedBox(height: 24),
              SettingsWidget(
                customSubheadStyle: customSubheadStyle,
                customButtonStyle: customButtonStyle,
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
