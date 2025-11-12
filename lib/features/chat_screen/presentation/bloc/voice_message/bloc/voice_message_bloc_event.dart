part of 'voice_message_bloc_bloc.dart';

@immutable
abstract class VoiceMessageBlocEvent {}

class SendVoiceEvent extends VoiceMessageBlocEvent {
  final VoiceMessage message;
  SendVoiceEvent(this.message);
}
