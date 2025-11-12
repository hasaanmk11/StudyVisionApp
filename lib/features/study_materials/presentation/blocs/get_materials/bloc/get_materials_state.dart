part of 'get_materials_bloc.dart';

abstract class GetMaterialsState {}

class GetMaterialsInitial extends GetMaterialsState {}

class GetMaterialsLoading extends GetMaterialsState {}

class GetMaterialsLoaded extends GetMaterialsState {
  final List<MaterialModel> materials;
  GetMaterialsLoaded(this.materials);
}

class GetMaterialsError extends GetMaterialsState {
  final String message;
  GetMaterialsError(this.message);
}
