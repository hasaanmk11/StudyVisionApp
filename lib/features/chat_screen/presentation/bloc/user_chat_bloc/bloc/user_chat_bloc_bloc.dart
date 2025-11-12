import 'package:app/features/chat_screen/data/model/user_message_model.dart';
import 'package:app/features/chat_screen/domain/usecase/send_message.dart';
import 'package:bloc/bloc.dart';

part 'user_chat_bloc_event.dart';
part 'user_chat_bloc_state.dart';

class UserChatBlocBloc extends Bloc<UserChatBlocEvent, UserChatBlocState> {
  final SendChatMessage sendChatMessage;
  UserChatBlocBloc(this.sendChatMessage) : super(UserChatBlocInitial()) {
    on<UserChatBlocEvent>((event, emit) async {
      await sendChatMessage.call(event.id, event.messageModel);
    });
  }
}
