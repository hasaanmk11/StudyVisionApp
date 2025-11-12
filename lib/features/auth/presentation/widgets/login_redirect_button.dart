import 'package:flutter/material.dart';

Widget buildLoginRedirect(BuildContext context) => Row(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
    const Text("Already have an account? "),
    GestureDetector(
      onTap: () => Navigator.of(context).pushNamed("/login"),
      child: const Text(
        "Login",
        style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blueAccent),
      ),
    ),
  ],
);
