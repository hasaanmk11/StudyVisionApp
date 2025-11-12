part of 'upload_image_cubit.dart';

@immutable
sealed class UploadImageState {}

final class UploadImageInitial extends UploadImageState {}

final class UploadImageUploading extends UploadImageState {}

final class UploadImageUploaded extends UploadImageState {
  final String imageUrl;
  UploadImageUploaded(this.imageUrl);
}

final class UploadImageError extends UploadImageState {
  final String message;
  UploadImageError(this.message);
}
