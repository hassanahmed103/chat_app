import 'package:equatable/equatable.dart';

class UserModel extends Equatable {
  final String id;
  final String email;
  final String name;
  final String imageProfile;
  final String? password;

  const UserModel({
    required this.id,
    required this.email,
    required this.name,
    required this.imageProfile,
    this.password,
  });
  UserModel copyWith({
    String? id,
    String? email,
    String? name,
    String? imageProfile,
    String? password,
  }) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      imageProfile: imageProfile ?? this.imageProfile,
      password: password ?? this.password,
    );
  }

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    id: json["id"],
    email: json["email"],
    name: json["name"],
    imageProfile: json["imageProfile"],
    password: json["password"]as String?,
  );
  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "email": email,
      "name": name,
      "imageProfile": imageProfile,
      "password": password,
    };
  }

  static List<UserModel> decodeList(List jsonList) =>
      jsonList.map((e) => UserModel.fromJson(e)).toList();

  @override
  List<Object?> get props => [id, email, name, imageProfile, password];
}
