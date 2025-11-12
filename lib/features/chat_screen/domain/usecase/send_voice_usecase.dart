import 'package:app/features/chat_screen/data/model/voice_message.dart';
import 'package:app/features/chat_screen/domain/repository/send_voice_message_repo.dart';

class SendVoiceUsecase {
  final SendVoiceMessageRepo repo;

  SendVoiceUsecase(this.repo);

  Future<void> call(VoiceMessage message) async {
    return await repo.sendVoiceMessage(message);
  }
}
