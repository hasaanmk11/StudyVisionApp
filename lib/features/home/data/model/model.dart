class TrendingRoomModel {
  final String id;
  final String roomName;
  final List<String> tags;
  final List<String> participants;
  final String privacy;
  final String image;
  final bool isLive;
  final String category;

  TrendingRoomModel(
      {required this.id,
      required this.roomName,
      required this.tags,
      required this.participants,
      required this.privacy,
      required this.image,
      required this.isLive,
      required this.category});
}
