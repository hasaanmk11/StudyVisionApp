class TrendingRoomEntity {
  final String id;
  final String roomName;
  final String tags;
  final String privacy;
  final List<String> participants;
  final String image;
  final bool isLive;

  TrendingRoomEntity(
      {required this.id,
      required this.roomName,
      required this.privacy,
      required this.participants,
      required this.image,
      required this.isLive,
      required this.tags});
}
