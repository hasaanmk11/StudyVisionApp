import 'dart:io';

sealed class PickImageState {}

final class PickImageInitial extends PickImageState {}

final class PickImageLoading extends PickImageState {}

final class PickImagePreview extends PickImageState {
  final File imageFile;
  PickImagePreview(this.imageFile);
}

final class PickImageSuccess extends PickImageState {}

final class PickImageError extends PickImageState {}
