import 'package:cube_3d_poc_app/model/user_model.dart';

class StoryModel {
  final int id;
  final UserModel user;
  final String imageUrl;
  final String? caption;
  final String createdAt;
  final Duration durationSeconds;

  StoryModel({
    required this.id,
    required this.user,
    required this.imageUrl,
    this.caption,
    required this.createdAt,
    required this.durationSeconds,
  });

  factory StoryModel.fromJson(Map<String, dynamic> json) => StoryModel(
    id: json["id"],
    user: UserModel.fromJson(json["user"]),
    imageUrl: json["imageUrl"] ?? "",
    caption: json["caption"],
    createdAt: json["createdAt"],
    durationSeconds: Duration(seconds: json["durationSeconds"] ?? 5),
  );
}
