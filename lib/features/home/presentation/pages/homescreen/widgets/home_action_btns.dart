import 'package:app/features/chat_bot/presentation/pages/chat_bot.dart';
import 'package:app/features/create_room/presentation/pages/create_room.dart';
import 'package:app/features/explore/presentation/pages/explore_screen.dart';
import 'package:app/features/home/presentation/pages/homescreen/widgets/action_buttons.dart';
import 'package:app/features/join_room/presentation/pages/join_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class ActionButtonsRow extends StatelessWidget {
  const ActionButtonsRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        InkWell(
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute(builder: (context) => CreateStudyRoomScreen()),
          ),
          child: actionButton(Icons.add, "Create Room", Colors.lightBlue),
        ),
        InkWell(
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute(
                builder: (context) => const ExploreGroupsScreen()),
          ),
          child: actionButton(Icons.search, "Explore", Colors.purple),
        ),
        InkWell(
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute(builder: (context) => ChatBotScreen()),
          ),
          child: actionButton(Icons.chat, "Assistant", Colors.lightGreen),
        ),
        InkWell(
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute(builder: (context) => const JoinRoomScreen()),
          ),
          child: actionButton(Icons.group, "Join Room", Colors.orange),
        ),
      ],
    );
  }
}
