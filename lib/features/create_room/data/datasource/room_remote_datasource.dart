import 'package:app/features/create_room/data/model/study_room.dart';
import 'package:cloud_firestore/cloud_firestore.dart';


abstract class RoomRemoteDataSource {
  Future<void> createRoom(RoomModel room);
}

class RoomRemoteDataSourceImpl implements RoomRemoteDataSource {
  final FirebaseFirestore firestore;

  RoomRemoteDataSourceImpl(this.firestore);

  @override
  Future<void> createRoom(RoomModel room) async {
    await firestore.collection('rooms').doc(room.roomName).set(room.toMap());
  }
}
