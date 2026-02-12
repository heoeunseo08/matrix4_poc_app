import 'package:cube_3d_poc_app/model/stories_model.dart';
import 'package:cube_3d_poc_app/model/user_model.dart';

class UserStoryGroup {
  final UserModel user;
  final List<StoryModel> stories;
  int currentIndex = 0;

  UserStoryGroup({required this.user, required this.stories});

  static List<UserStoryGroup> groupByUser(List<StoryModel> stories){
    final map = <int, List<StoryModel>>{};

    for(final s in stories){
      (map[s.user.id] ??= []).add(s);
    }

    return map.values.map((e) => UserStoryGroup(user: e.first.user, stories: stories),).toList();
  }
}