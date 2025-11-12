import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'get_materials_event.dart';
part 'get_materials_state.dart';

class GetMaterialsBloc extends Bloc<GetMaterialsEvent, GetMaterialsState> {
  GetMaterialsBloc() : super(GetMaterialsInitial()) {
    on<GetMaterialsEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}
