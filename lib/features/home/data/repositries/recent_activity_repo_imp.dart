import 'package:app/features/chat_screen/data/model/user_message_model.dart';
import 'package:app/features/home/data/datasources/recent_activity_repo_datasource.dart';
import 'package:app/features/home/domain/repository/recent_activity_repo.dart';

/// Repository layer connects domain <-> data
class RecentMessagesRepoImpl implements RecentMessagesRepository {
  final RecentMessagesRemoteDataSource remoteDataSource;

  RecentMessagesRepoImpl(this.remoteDataSource);

  @override
  Stream<List<UserMessageModel>> getRecentMessages(String currentUserId) {
    return remoteDataSource.fetchRecentMessages(currentUserId);
  }
}
