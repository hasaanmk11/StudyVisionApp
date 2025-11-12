import 'package:app/core/constants/app_colors.dart';
import 'package:app/features/home/presentation/pages/homescreen/blocs/bloc/trending_room_bloc_bloc.dart';
import 'package:app/features/home/presentation/pages/homescreen/widgets/trending_room_card.dart';
import 'package:app/features/join_room/presentation/pages/join_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TrendingRoomSection extends StatelessWidget {
  const TrendingRoomSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TrendingRoomBlocBloc, TrendingRoomBlocState>(
      builder: (context, state) {
        if (state is TrendingBlocLoading) {
          return const SizedBox(
            height: 150,
            child:
                Center(child: CircularProgressIndicator(color: Colors.white)),
          );
        } else if (state is TrendingBlocLoaded) {
          if (state.rooms.isEmpty) {
            return const SizedBox(
              height: 150,
              child: Center(
                child: Text(
                  "No trending rooms available",
                  style: TextStyle(color: Colors.white70),
                ),
              ),
            );
          }

          return ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(vertical: 6),
            itemCount: state.rooms.length,
            itemBuilder: (context, index) {
              final room = state.rooms[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 10.0),
                child: InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => JoinRoomScreen(
                          roomName: room.roomName,
                        ),
                      ),
                    );
                  },
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      minHeight: 80,
                      maxHeight: 80,
                    ),
                    child: studyRoomCard(
                      AppColors.textFieldcolor.withValues(alpha: 0.8),
                      room.roomName,
                      room.tags,
                      room.participants.length.toString(),
                      room.isLive,
                      context,
                      room.image,
                      alignStatusLeft: true,
                    ),
                  ),
                ),
              );
            },
          );
        } else if (state is TrendingBlocError) {
          return SizedBox(
            height: 150,
            child: Center(
              child: Text(
                "Error: ${state.message}",
                style: const TextStyle(color: Colors.red),
              ),
            ),
          );
        } else {
          return const SizedBox(height: 150);
        }
      },
    );
  }
}
