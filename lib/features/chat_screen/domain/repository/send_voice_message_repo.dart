import 'package:app/features/chat_screen/data/model/voice_message.dart';

abstract class SendVoiceMessageRepo {
  Future<void> sendVoiceMessage(VoiceMessage message);
}
