import 'package:app/features/chat_screen/data/model/user_model.dart';
import 'package:app/features/chat_screen/domain/usecase/get_user_chat_usecase.dart';
import 'package:bloc/bloc.dart';

part 'user_chat_event.dart';
part 'user_chat_state.dart';

class UserChatBloc extends Bloc<UserChatEvent, UserChatState> {
  final GetUserChatUsecase getUserChatUsecase;

  UserChatBloc(this.getUserChatUsecase) : super(UserChatInitial()) {
    on<UserChatEvent>((event, emit) async {
      await emit.forEach<List<UserChatModel>>(
        getUserChatUsecase(event.search_name),
        onData: (users) => UserChatState(users),
        onError: (error, stackTrace) => UserChatError(error.toString()),
      );
      
    });
  }
}
