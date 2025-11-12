part of 'recording_cubit.dart';

@immutable
sealed class RecordingState {}

final class RecordingInitial extends RecordingState {}

final class RecordingReady extends RecordingState {}

final class RecordingInProgress extends RecordingState {}

final class RecordingStopped extends RecordingState {}

final class RecordingUploading extends RecordingState {}

final class RecordingUploaded extends RecordingState {
  final String url;
  RecordingUploaded(this.url);
}

final class RecordingError extends RecordingState {
  final String message;
  RecordingError(this.message);
}
