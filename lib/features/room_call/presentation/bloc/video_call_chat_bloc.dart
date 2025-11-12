import 'dart:math';

import 'package:app/features/room_call/domain/entities/message.dart';
import 'package:app/features/room_call/domain/usecases/get_message.dart';

import 'package:app/features/room_call/domain/usecases/send_message.dart';
import 'package:bloc/bloc.dart';

part 'video_call_chat_event.dart';
part 'video_call_chat_state.dart';

class VideoCallChatBloc extends Bloc<VideoCallChatEvent, VideoCallChatState> {
  final SendMessage sendMessage;
  final GetMessages getMessages;
  VideoCallChatBloc(this.sendMessage, this.getMessages)
      : super(VideoCallChatInitial()) {
    on<SendMessageeEvemt>((event, emit) {
      sendMessage.call(event.message.id, event.message);
    });
    on<GetMessagesFromFirebase>((event, emit) async {
      emit(VideoCallChatLoading());

      try {
        await emit.forEach<List<Message>>(
          getMessages.call(event.roomId), 
          onData: (messages) => VideoCallChatLoaded(messages),
          onError: (error, _) => VideoCallChatError(error.toString()),
        );
      } catch (e) {
        emit(VideoCallChatError(e.toString()));
      }
    });
  }
}
