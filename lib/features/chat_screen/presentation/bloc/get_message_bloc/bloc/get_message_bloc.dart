import 'package:app/features/chat_screen/data/model/user_message_model.dart';
import 'package:app/features/chat_screen/domain/usecase/get_user_chat_message.dart';
import 'package:bloc/bloc.dart';
import 'package:rxdart/rxdart.dart';

part 'get_message_event.dart';
part 'get_message_state.dart';

class GetMessageBloc extends Bloc<GetMessageEvent, GetMessageState> {
  final GetUserMessage getUserMessage;

  GetMessageBloc(this.getUserMessage) : super(GetMessageInitial()) {
    on<GetMessageEvent>((event, emit) async {
      final myStream = getUserMessage.call(event.currentUserId, event.id);
      final otherStream = getUserMessage.call(event.id, event.currentUserId);

      await emit.forEach(
        CombineLatestStream.combine2<List<UserMessageModel>,
            List<UserMessageModel>, GetMessageStateSeparate>(
          myStream,
          otherStream,
          (myMessages, otherMessages) => GetMessageStateSeparate(
            myMessages: myMessages,
            otherMessages: otherMessages,
          ),
        ),
        onData: (state) => state,
      );
    });
  }
}
