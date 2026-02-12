import 'package:cube_3d_poc_app/model/user_story_group.dart';
import 'package:flutter/material.dart';

class StoryAvatar extends StatelessWidget {
  const StoryAvatar({super.key, required this.onTap, required this.group});

  final VoidCallback onTap;
  final UserStoryGroup group;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(3),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [Color(0xffff1b1b), Color(0xffff8612)],
                  begin: AlignmentGeometry.topRight,
                  end: AlignmentGeometry.bottomLeft,
                ),
              ),
              child: ClipOval(
                child: Container(
                  height: 60,
                  width: 60,
                  color: Colors.white,
                  alignment: Alignment.center,
                  child: group.user.profileImageUrl.isNotEmpty
                      ? Image.network(
                          group.user.profileImageUrl,
                          width: 60,
                          height: 60,
                          fit: BoxFit.cover,
                        )
                      : const Icon(
                          Icons.account_circle,
                          size: 60,
                          color: Colors.grey,
                        ),
                ),
              ),
            ),
            SizedBox(height: 4),
            SizedBox(
              width: 75,
              child: Text(group.user.username,
              style: TextStyle(
                color: Colors.white,
                fontSize: 12,
              ),textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            )
          ],
        ),
      ),
    );
  }
}
