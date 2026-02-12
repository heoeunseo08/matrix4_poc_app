import 'dart:convert';

import 'package:cube_3d_poc_app/components/story_avatar.dart';
import 'package:cube_3d_poc_app/model/stories_model.dart';
import 'package:cube_3d_poc_app/model/user_story_group.dart';
import 'package:cube_3d_poc_app/screen/story_viewer_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<UserStoryGroup> groups = [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      try {
        final data = await rootBundle.loadString('assets/stories.json');
        final stories = (jsonDecode(data)["stories"] as List<dynamic>)
            .map((e) => StoryModel.fromJson(e))
            .toList();

        groups = UserStoryGroup.groupByUser(stories);
      } finally {
        setState(() {});
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (groups.isEmpty)
      return Scaffold(body: Center(child: CircularProgressIndicator()));
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(
              height: 100,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: groups.length,
                itemBuilder: (context, index) =>
                    StoryAvatar(onTap: () {
                      Navigator.of(context).push(
                          PageRouteBuilder(
                              transitionsBuilder: (_, animation, _, child) =>
                                  FadeTransition(
                                    opacity: animation, child: child,),
                              pageBuilder: (_, _, _) => StoryViewerScreen(groups: groups,initialUserIndex: index,),
                          )
                      );
                    }, group: groups[index]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
