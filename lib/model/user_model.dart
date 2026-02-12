class UserModel {
  final int id;
  final String username;
  final String profileImageUrl;

  UserModel({
    required this.id,
    required this.username,
    required this.profileImageUrl,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    id: json["id"],
    username: json["username"],
    profileImageUrl: json["profileImageUrl"] ?? "",
  );
}
