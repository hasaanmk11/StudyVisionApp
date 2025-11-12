import 'dart:io';

import '../entities/message.dart';
import '../repositories/chat_repository.dart';

class SendBotMessageUseCase {
  final ChatBotRepository repository;

  SendBotMessageUseCase(this.repository);

  Future<Message> call(String prompt) {
    return repository.sendMessage(prompt);
  }


  
  Future<Message> sendImageUseCase(File path, [String? description]) {
    return repository.sendImage(path, description);
  }

}
