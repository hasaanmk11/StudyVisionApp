import 'dart:io';

import '../entities/message.dart';

abstract class ChatBotRepository {
  Future<Message> sendMessage(String prompt);
  Future<Message> sendImage(File path, [String? description]);
}
