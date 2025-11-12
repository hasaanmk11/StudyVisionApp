
import 'package:app/features/auth/data/models/user_model.dart';
import 'package:app/features/auth/domain/entities/user.dart';
import 'package:app/features/home/data/datasources/user_info_data_souce.dart';

import 'package:app/features/home/domain/repository/get_user_info.dart';

class GetUserRepoImp implements GetUserInforeposatory {
  final UserInfoDataSouce remoteDataSource;

  GetUserRepoImp(this.remoteDataSource);

  @override
  Future<UserModel> getuserinfo() {
    return remoteDataSource.getuser();
  }
}
