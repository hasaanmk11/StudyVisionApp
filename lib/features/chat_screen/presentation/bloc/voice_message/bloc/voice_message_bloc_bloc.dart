import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:app/features/chat_screen/data/model/voice_message.dart';
import 'package:app/features/chat_screen/domain/usecase/send_voice_usecase.dart';

part 'voice_message_bloc_event.dart';
part 'voice_message_bloc_state.dart';

class VoiceMessageBlocBloc
    extends Bloc<VoiceMessageBlocEvent, VoiceMessageBlocState> {
  final SendVoiceUsecase sendVoiceUsecase;

  VoiceMessageBlocBloc(this.sendVoiceUsecase)
      : super(VoiceMessageBlocInitial()) {
    on<SendVoiceEvent>((event, emit) async {
      emit(VoiceMessageSending());
      try {
        await sendVoiceUsecase(event.message);
        emit(VoiceMessageSent());
      } catch (e) {
        emit(VoiceMessageError(e.toString()));
      }
    });
  }
}
