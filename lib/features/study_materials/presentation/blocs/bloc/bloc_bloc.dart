import 'dart:io';

import 'package:app/features/study_materials/data/model/meterial_model.dart';
import 'package:app/features/study_materials/domain/usescase/send_materials.dart';
import 'package:bloc/bloc.dart';

part 'bloc_event.dart';
part 'bloc_state.dart';

class SendMaterialBloc extends Bloc<BlocEvent, BlocState> {
  final SendMaterials sendMaterialsUsecase;
  SendMaterialBloc(this.sendMaterialsUsecase) : super(BlocInitial()) {
    on<SendMaterialEvent>((event, emit) async {
      await sendMaterialsUsecase.call(event.model, event.imageFile);
    });
   
  }
}

