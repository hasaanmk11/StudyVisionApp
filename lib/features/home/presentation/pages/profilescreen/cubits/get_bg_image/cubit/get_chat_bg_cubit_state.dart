part of 'get_chat_bg_cubit_cubit.dart';

 class GetChatBgCubitState {}

final class GetChatBgInitial extends GetChatBgCubitState {}

final class GetChatBgLoading extends GetChatBgCubitState {}

final class GetChatBgLoaded extends GetChatBgCubitState {
  final String imageUrl;
  GetChatBgLoaded(this.imageUrl);
}

final class GetChatBgEmpty extends GetChatBgCubitState {}

final class GetChatBgError extends GetChatBgCubitState {
  final String message;
  GetChatBgError(this.message);
}
