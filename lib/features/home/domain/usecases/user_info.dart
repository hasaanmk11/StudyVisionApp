import 'package:app/features/auth/data/models/user_model.dart';
import 'package:app/features/auth/domain/entities/user.dart';
import 'package:app/features/home/domain/repository/get_user_info.dart';

class UserInfo {
  final GetUserInforeposatory repository;

  UserInfo(this.repository);

  Future<UserModel> call() {
    return repository.getuserinfo();
  }
}
