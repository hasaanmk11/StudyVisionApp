import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/message.dart';
import '../../domain/usecases/send_message_usecase.dart';
import 'chat_bot_event.dart';
import 'chat_bot_state.dart';

class ChatBloc extends Bloc<ChatEvent, ChatState> {
  final SendBotMessageUseCase sendMessageUseCase;

  final List<Message> _messages = [
    Message(
      text:
          "Hello! I'm your AI Study Assistant. How can I help you today with your studies?",
      isUser: false,
    ),
  ];

  ChatBloc({required this.sendMessageUseCase})
      : super(ChatInitial(List.from([
          Message(
            text:
                "Hello! I'm your AI Study Assistant. How can I help you today with your studies?",
            isUser: false,
          ),
        ]))) {

    on<SendMessageEvent>((event, emit) async {
      if (event.message.trim().isEmpty)
        return; 
      _messages.add(Message(text: event.message, isUser: true));
      emit(ChatLoading(List.from(_messages)));

      try {
        final aiMessage = await sendMessageUseCase(event.message);
        _messages.add(aiMessage);
        emit(ChatSuccess(List.from(_messages)));
      } catch (e) {
        emit(ChatError(e.toString(), List.from(_messages)));
      }
    });

    
on<SendImageEvent>((event, emit) async {
  
  _messages.add(Message(text: event.description ?? "", isUser: true, image: event.image));
  emit(ChatLoading(List.from(_messages)));

  try {
    final aiMessage = await sendMessageUseCase.sendImageUseCase(event.image, event.description);
    _messages.add(aiMessage);
    emit(ChatSuccess(List.from(_messages)));
  } catch (e) {
    emit(ChatError(e.toString(), List.from(_messages)));
  }
});
        }}
