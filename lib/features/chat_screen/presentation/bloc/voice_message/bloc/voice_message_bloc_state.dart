part of 'voice_message_bloc_bloc.dart';

@immutable
abstract class VoiceMessageBlocState {}

class VoiceMessageBlocInitial extends VoiceMessageBlocState {}

class VoiceMessageSending extends VoiceMessageBlocState {}

class VoiceMessageSent extends VoiceMessageBlocState {}

class VoiceMessageError extends VoiceMessageBlocState {
  final String error;
  VoiceMessageError(this.error);
}
