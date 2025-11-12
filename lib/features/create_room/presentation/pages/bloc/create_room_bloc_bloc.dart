import 'package:app/features/create_room/domain/usecases/create_room.dart';
import 'package:app/features/create_room/presentation/pages/bloc/create_room_bloc_event.dart';
import 'package:app/features/create_room/presentation/pages/bloc/create_room_bloc_state.dart';
import 'package:bloc/bloc.dart';

class CreateRoomBlocBloc extends Bloc<CreateRoomEvent, CreateRoomBlocState> {
  final CreateRoomUseCase createRoomUseCase;
  CreateRoomBlocBloc(this.createRoomUseCase) : super(CreateRoomBlocInitial()) {
    on<CreateRoomPressed>((event, emit) async {
      emit(CreateRoomLoading());
      try {
        await createRoomUseCase.call(event.room);
        emit(CreateRoomSuccess(
            enableVideoChat: event.enableVideoChat,
            enableVoiceChat: event.enableVoiceChat));
      } catch (e) {
        emit(CreateRoomFailure(e.toString()));
      }
    });
  }
}
