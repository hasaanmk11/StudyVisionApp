class MaterialModel {
  final String title;
  final String description;
  final String? category;
  final String? imageUrl;
  final String date;
  final String createdUserId;

  MaterialModel(
      {required this.title,
      required this.description,
      required this.category,
      this.imageUrl,
      required this.date,
      required this.createdUserId});

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'category': category,
      'imageUrl': imageUrl,
      'date': date,
      "createdUserId": createdUserId
    };
  }

  factory MaterialModel.fromMap(Map<String, dynamic> map) {
    return MaterialModel(
        title: map['title'] ?? '',
        description: map['description'] ?? '',
        category: map['category'] ?? '',
        imageUrl: map['imageUrl'],
        date: map['date'] ?? '',
        createdUserId: map["createdUserId"] ?? '');
  }
}
