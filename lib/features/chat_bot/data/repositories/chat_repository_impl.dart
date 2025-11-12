import 'dart:io';

import '../../domain/entities/message.dart';
import '../../domain/repositories/chat_repository.dart';
import '../datasources/chat_api_service.dart';

class ChatBotRepositoryImpl implements ChatBotRepository {
  final ChatBotApiService apiService;

  ChatBotRepositoryImpl(this.apiService);

  @override
  Future<Message> sendMessage(String prompt) async {
    return await apiService.sendMessage(prompt);
  }

  @override
Future<Message> sendImage(File path, [String? description]) {
    return apiService.sendImage(imageFile: path, prompt: description);
  }

}
