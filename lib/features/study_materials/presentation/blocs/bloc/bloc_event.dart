part of 'bloc_bloc.dart';

class BlocEvent {}

class SendMaterialEvent extends BlocEvent {
  final MaterialModel model;
  final File? imageFile;

  SendMaterialEvent({required this.model, this.imageFile});
}

class GetMaterialsEvent extends BlocEvent {
  final List<GetMaterialsEvent> model;

  GetMaterialsEvent({required this.model});
}
