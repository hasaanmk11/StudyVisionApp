import 'package:app/core/constants/app_colors.dart';
import 'package:app/features/chat_screen/presentation/pages/chat_screen.dart';
import 'package:app/features/explore/presentation/pages/explore_screen.dart';
import 'package:app/features/home/presentation/pages/homescreen/blocs/recent_activity_bloc/bloc/recent_activity_bloc.dart';
import 'package:app/features/home/presentation/pages/profilescreen/profile_screen.dart';
import 'package:app/features/study_materials/presentation/pages/study_materials.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BottomNav extends StatefulWidget {
  const BottomNav({super.key});

  @override
  State<BottomNav> createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNav> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      backgroundColor: AppColors.textFieldcolor,
      selectedItemColor: Colors.blueAccent,
      unselectedItemColor: Colors.white70,
      selectedLabelStyle: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.bold,
      ),
      unselectedLabelStyle: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.normal,
      ),
      items: [
        const BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
        BottomNavigationBarItem(
            icon: InkWell(
                onTap: () {
                  Navigator.of(context).push(MaterialPageRoute(
                    builder: (context) => const ExploreGroupsScreen(),
                  ));
                },
                child: const Icon(Icons.explore)),
            label: "Explore"),
        BottomNavigationBarItem(
            icon: InkWell(
                onTap: () => Navigator.of(context).push(MaterialPageRoute(
                      builder: (context) => StudyMaterialsScreen(),
                    )),
                child: const Icon(Icons.add_box)),
            label: "Add Materials"),
        BottomNavigationBarItem(
          icon: InkWell(
              onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (context) => const ChatScreen()),
                  ),
              child: BlocBuilder<RecentActivityBloc, RecentActivityState>(
                builder: (context, state) {
                  bool hasNewMessage = false;

                  if (state is RecentMessagesLoaded &&
                      state.messages.isNotEmpty) {
                    hasNewMessage = true;
                  }

                  return Stack(
                    clipBehavior: Clip.none,
                    children: [
                      const Icon(
                        Icons.chat,
                        size: 22,
                      ),
                      if (hasNewMessage)
                        const Positioned(
                          right: 0,
                          top: 0,
                          child: CircleAvatar(
                            backgroundColor: Colors.green,
                            radius: 7,
                            child: Center(
                              child: Text(
                                "New",
                                style: TextStyle(
                                  color: AppColors.whiteColor,
                                  fontSize: 6,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  );
                },
              )),
          label: "Chats",
        ),
        BottomNavigationBarItem(
            icon: InkWell(
                onTap: () => Navigator.of(context).push(MaterialPageRoute(
                      builder: (context) => const ProfileScreen(),
                    )),
                child: const Icon(Icons.person)),
            label: "Profile"),
      ],
    );
  }
}
