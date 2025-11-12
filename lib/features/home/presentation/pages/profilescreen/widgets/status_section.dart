import 'package:app/core/constants/app_colors.dart';
import 'package:app/features/home/presentation/pages/profilescreen/cubits/cretaed_rooms_cubit/cubit/created_room_cubit.dart';
import 'package:app/features/home/presentation/pages/profilescreen/cubits/total_joined_room/cubit/total_joined_room_cubit.dart';
import 'package:app/features/home/presentation/pages/profilescreen/widgets/status_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class StatusWidget extends StatelessWidget {
  const StatusWidget({super.key, required this.customSubheadStyle});

  final TextStyle customSubheadStyle;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.appCommonCardColor,
        border: Border.all(color: AppColors.whiteColor.withValues(alpha: 0.1)),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.analytics_outlined,
                color: AppColors.profileIconsColor,
                size: 24,
              ),
              const SizedBox(width: 12),
              Text('Activity Status', style: customSubheadStyle),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              BlocBuilder<CreatedRoomCubit, CreatedRoomState>(
                builder: (context, state) {
                  int roomsCount = state.CratedRoomCount;
                  return StatCard(
                    icon: Icons.add_circle_outline,
                    label: 'Created Rooms',
                    value: roomsCount,
                  );
                },
              ),
              const StatCard(
                icon: Icons.chat,
                label: 'Chats',
                value: 1,
              ),
              BlocBuilder<TotalJoinedRoomCubit, TotalJoinedRoomState>(
                builder: (context, state) {
                  final count = state.count;
                  return StatCard(
                    icon: Icons.join_full,
                    label: 'Joined Rooms',
                    value: count,
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
