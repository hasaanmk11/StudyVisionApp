import 'package:app/features/study_materials/data/model/meterial_model.dart';
import 'package:app/features/study_materials/domain/usescase/get_materials.dart';
import 'package:bloc/bloc.dart';

part 'get_materials_event.dart';
part 'get_materials_state.dart';

class GetMaterialsBloc extends Bloc<GetMaterialsEvent, GetMaterialsState> {
  final GetMaterials repos;

  GetMaterialsBloc(this.repos) : super(GetMaterialsInitial()) {
    on<LoadMaterialsEvent>((event, emit) async {
      try {
        emit(GetMaterialsLoading());

        final List<MaterialModel> response = await repos.call();

        emit(GetMaterialsLoaded(response));
      } catch (e) {
        emit(GetMaterialsError(e.toString()));
      }
    });
  }
}
