import '../../domain/entities/user.dart';

class UserModel extends User {
  final String? password;
  final String? image;
  final String? description;
  final String? gender;

  UserModel(
      {required super.id,
      required super.name,
      required super.email,
      this.password,
      this.description,
      required this.gender,
      this.image});

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
        id: json['id'] ?? json['uid'] ?? '',
        name: json['name'] ??
            json['username'] ??
            json['displayName'] ??
            'Unknown User',
        description: json["description"],
        image: json["imageUrl"],
        email: json['email'] ?? '',
        gender: json['gender']);
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "email": email,
      if (password != null) "password": password,
    };
  }
}
