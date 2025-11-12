import 'package:app/core/constants/app_colors.dart';
import 'package:app/features/home/presentation/pages/homescreen/blocs/bloc/trending_room_bloc_bloc.dart';
import 'package:app/features/home/presentation/pages/homescreen/blocs/recent_activity_bloc/bloc/recent_activity_bloc.dart';
import 'package:app/features/home/presentation/pages/homescreen/widgets/recent_card.dart';
import 'package:app/features/home/presentation/pages/homescreen/widgets/trending_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

class ContentSections extends StatelessWidget {
  const ContentSections();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TrendingRoomBlocBloc, TrendingRoomBlocState>(
      builder: (context, trendingState) {
        return BlocBuilder<RecentActivityBloc, RecentActivityState>(
          builder: (context, recentState) {
            bool isTrendingLoading = trendingState is TrendingBlocLoading;
            bool isRecentLoading = recentState is RecentMessagesLoading;

            if (isTrendingLoading || isRecentLoading) {
              return const Center(
                child: CircularProgressIndicator(color: Colors.white),
              );
            }

            final rooms =
                trendingState is TrendingBlocLoaded ? trendingState.rooms : [];
            final messages =
                recentState is RecentMessagesLoaded ? recentState.messages : [];

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 6),
                Text(
                  "Trending Study Rooms",
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                if (rooms.isEmpty)
                  const Text(
                    "No trending rooms yet.",
                    style: TextStyle(color: Colors.white70),
                  )
                else
                  const TrendingRoomSection(),
                const SizedBox(height: 16),
                Text(
                  "Recent Activity",
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                if (messages.isEmpty)
                  const Text(
                    "No recent activity yet.",
                    style: TextStyle(color: Colors.white70),
                  )
                else
                  Column(
                    children: messages
                        .take(3)
                        .map(
                          (msg) => recentActivityCard(
                            AppColors.textFieldcolor.withValues(alpha: 0.8),
                            msg.name,
                            "New message:",
                            msg.message,
                            msg.time.toString(),
                            msg.image,
                          ),
                        )
                        .toList(),
                  ),
              ],
            );
          },
        );
      },
    );
  }
}
