// data/datasources/trending_room_remote_datasource.dart
import 'dart:developer';

import 'package:app/features/home/data/model/model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

abstract class TrendingRoomRemoteDataSource {
  Future<List<TrendingRoomModel>> fetchRooms({String? userCategory});
}

class TrendingRoomRemoteDataSourceImpl implements TrendingRoomRemoteDataSource {
  final FirebaseFirestore firestore;

  TrendingRoomRemoteDataSourceImpl(this.firestore);

  @override
  Future<List<TrendingRoomModel>> fetchRooms({String? userCategory}) async {
    final snapshot = await firestore.collection('rooms').get();

    return snapshot.docs.map((doc) {
      final data = doc.data();
      final participants = List<String>.from(data['participants'] ?? []);
      final tags = List<String>.from(data['tags'] ?? []);

      return TrendingRoomModel(
          id: doc.id,
          roomName: data['roomName'] ?? '',
          tags: tags,
          participants: participants,
          privacy: data['privacy'] ?? 'Public',
          image: data['image'],
          isLive: data["isLive"],
          category: tags[0]);
    }).where((room) {
      final enoughParticipants = room.participants.length > 2;
      final matchesCategory = userCategory == null ||
          room.tags
              .map((t) => t.toLowerCase())
              .contains(userCategory.toLowerCase());
      return enoughParticipants && matchesCategory;
    }).toList();
  }
}
