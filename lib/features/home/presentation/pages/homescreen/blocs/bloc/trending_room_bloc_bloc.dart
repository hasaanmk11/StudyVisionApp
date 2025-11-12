import 'package:app/core/constants/get_user_category.dart';
import 'package:app/features/home/domain/entity/room_entity.dart';
import 'package:app/features/home/domain/usecases/get_trending_usecase.dart';
import 'package:bloc/bloc.dart';

part 'trending_room_bloc_event.dart';
part 'trending_room_bloc_state.dart';

class TrendingRoomBlocBloc
    extends Bloc<TrendingRoomBlocEvent, TrendingRoomBlocState> {
  final GetPublicRooms getPublicRoomsUseCase;
  TrendingRoomBlocBloc(this.getPublicRoomsUseCase)
      : super(TrendingRoomBlocInitial()) {
    on<FetchTrendingRooms>((event, emit) async {
      final categorys = await GetUserCategory.getUserCategory();
      emit(TrendingBlocLoading());
      try {
        final rooms = await getPublicRoomsUseCase(userCategory: categorys);
        emit(TrendingBlocLoaded(rooms));
      } catch (e) {
        emit(TrendingBlocError(e.toString()));
      }
    });
  }
}
