import 'package:flutter/material.dart';

Widget buildDivider() => const Row(
      children: [
        Expanded(child: Divider(color: Colors.grey)),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 8),
          child: Text("or continue with"),
        ),
        Expanded(child: Divider(color: Colors.grey)),
      ],
    );

