import 'dart:io';

class Message {
  final String? text;
  final bool isUser;
  final File? image;

  Message({this.text, this.image, required this.isUser});
}
