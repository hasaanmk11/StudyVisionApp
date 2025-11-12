import 'package:app/core/constants/app_colors.dart';
import 'package:app/core/constants/app_text.dart';
import 'package:app/core/firebase/cubit/check_activate_cubit.dart';
import 'package:app/core/firebase/get_current_user_id.dart';
import 'package:app/features/auth/data/datasources/uth_remote_data_source.dart';

import 'package:app/features/home/presentation/pages/homescreen/blocs/bloc/trending_room_bloc_bloc.dart';
import 'package:app/features/home/presentation/pages/homescreen/blocs/recent_activity_bloc/bloc/recent_activity_bloc.dart';
import 'package:app/features/home/presentation/pages/homescreen/widgets/deactivate_user_status.dart';
import 'package:app/features/home/presentation/pages/homescreen/widgets/home_action_btns.dart';
import 'package:app/features/home/presentation/pages/homescreen/widgets/home_content_section.dart';
import 'package:app/features/home/presentation/pages/homescreen/widgets/home_header.dart';

import 'package:app/features/home/presentation/pages/profilescreen/bloc/profile_bloc_bloc.dart';

import 'package:app/features/home/presentation/pages/homescreen/widgets/bottom_nav.dart';

import 'package:app/features/home/presentation/pages/homescreen/widgets/notification_green_card.dart';

import 'package:app/features/notification_screen/presentation/cubit/meeting_notification_cubit.dart';
import 'package:app/features/notification_screen/presentation/pages/notification.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    AuthRemoteDataSourceImpl.setUserOnlineStatus(true);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context
          .read<RecentActivityBloc>()
          .add(LoadRecentMessages(GetCurrentUserId.currentUserId));
      context.read<TrendingRoomBlocBloc>().add(FetchTrendingRooms());
      context.read<MeetingNotificationCubit>().listenToMeetings();
      BlocProvider.of<ProfileBlocBloc>(context).add(GetUserInfo());
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      AuthRemoteDataSourceImpl.setUserOnlineStatus(true);
    } else if (state == AppLifecycleState.paused) {
      AuthRemoteDataSourceImpl.setUserOnlineStatus(false);
      AuthRemoteDataSourceImpl.setUserLastTime();
    }
  }

  @override
  void dispose() {
    AuthRemoteDataSourceImpl.setUserOnlineStatus(false);
    AuthRemoteDataSourceImpl.setUserLastTime();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  @override
  Widget build(BuildContext context) {
    return BlocListener<CheckActivateCubit, CheckActivateState>(
      listener: (context, state) {
        if (state is UserDeactivated) {
          showDeactivatedDialog(context);
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.mainScreensColor,
        appBar: buildAppBar(context),
        body: const Padding(
          padding: EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                UserHeader(),
                SizedBox(height: 16),
                ActionButtonsRow(),
                SizedBox(height: 12),
                ContentSections(),
              ],
            ),
          ),
        ),
        bottomNavigationBar: const BottomNav(),
      ),
    );
  }

  AppBar buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.appBarColor,
      elevation: 0,
      scrolledUnderElevation: 0,
      title: const AppTextStyle(),
      actions: [
        Stack(
          children: [
            IconButton(
              icon: const Icon(Icons.notifications, color: Colors.white),
              onPressed: () {
                Navigator.of(context).push(MaterialPageRoute(
                  builder: (context) => const NotificationScreen(),
                ));
              },
            ),
            const NotificationGreenCard(),
          ],
        ),
        GestureDetector(
          onTap: () => Navigator.of(context).pushNamed("/profile"),
          child: BlocBuilder<ProfileBlocBloc, ProfileBlocState>(
            builder: (context, state) {
              if (state is ProfileBlocLoading) {
                return const CircularProgressIndicator();
              }
              if (state is ProfileBlocLoaded) {
                return CircleAvatar(
                  backgroundImage: NetworkImage(state.user.image.toString()),
                );
              }
              return const CircleAvatar();
            },
          ),
        ),
        const SizedBox(width: 16),
      ],
    );
  }
}
