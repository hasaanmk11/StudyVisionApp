import 'package:app/features/auth/domain/repositories/auth_repo.dart';


import '../entities/user.dart';

class Signup {
  final AuthRepository repository;

  Signup(this.repository);

  Future<User> call(String name, String email, String password) {
    return repository.signup(name, email, password);
  }

   Future<User> googleAuthcall() {
    return repository.googlesignup();
  }
}
