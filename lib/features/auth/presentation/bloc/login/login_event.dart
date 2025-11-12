part of 'login_bloc.dart';

class LoginEvent {}

class Loginuser extends LoginEvent {
  final String email;
  final String password;

  Loginuser({required this.email, required this.password});
}

class GoogleCreateUserWithLogin extends LoginEvent {

}


class ForgetPassWord extends LoginEvent{
  final TextEditingController email;
  final BuildContext ctx;
  ForgetPassWord({required this.email,required this.ctx});
}