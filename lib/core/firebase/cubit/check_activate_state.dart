part of 'check_activate_cubit.dart';

@immutable
sealed class CheckActivateState {}

final class CheckActivateInitial extends CheckActivateState {}

final class CheckActivateLoading extends CheckActivateState {}

final class UserActive extends CheckActivateState {}

final class UserDeactivated extends CheckActivateState {}

final class CheckActivateError extends CheckActivateState {
  final String message;
  CheckActivateError(this.message);
}
