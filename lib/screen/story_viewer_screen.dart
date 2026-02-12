import 'package:cube_3d_poc_app/components/cube_page_view.dart';
import 'package:cube_3d_poc_app/model/user_story_group.dart';
import 'package:flutter/material.dart';

class StoryViewerScreen extends StatefulWidget {
  const StoryViewerScreen({
    super.key,
    required this.groups,
    required this.initialUserIndex,
  });

  final List<UserStoryGroup> groups;
  final int initialUserIndex;

  @override
  State<StoryViewerScreen> createState() => _StoryViewerScreenState();
}

class _StoryViewerScreenState extends State<StoryViewerScreen>
    with SingleTickerProviderStateMixin {
  late final PageController pageController;
  late final AnimationController progress;
  int userIndex = 0;

  @override
  void initState() {
    super.initState();
    userIndex = widget.initialUserIndex;
    pageController = PageController(initialPage: userIndex);
    progress = AnimationController(vsync: this)
      ..addListener(() => setState(() {}))
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          next();
        }
      });
  }

  @override
  void dispose() {
    progress.dispose();
    pageController.dispose();
    super.dispose();
  }

  UserStoryGroup get group => widget.groups[userIndex];

  int get storyIndex => widget.groups[userIndex].currentIndex;

  set storyIndex(int value) => group.currentIndex = value;

  bool get isLastStory => storyIndex >= group.stories.length - 1;

  bool get isLastUser => userIndex >= group.stories.length - 1;

  void _startTimer() {
    progress
      ..reset()
      ..duration = group.stories[storyIndex].durationSeconds
      ..forward();
  }

  void _animateTo(int index) {
    pageController.animateToPage(
        index, duration: Duration(milliseconds: 400), curve: Curves.easeInOut);
  }

  void next() {
    if (!isLastStory) {
      setState(() {
        storyIndex++;
      });
    } else if (!isLastUser) {
      userIndex++;
      storyIndex = 0;
    } else {
      Navigator.pop(context);
      return;
    }
    _startTimer();
  }

  void previous() {
    if (storyIndex > 0) {
      setState(() {
        storyIndex--;
      });
    } else if (userIndex > 0) {
      setState(() {
        userIndex--;
      });
      _animateTo(userIndex);
    } else {
      return;
    }
    _startTimer();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: CubePageView(
        groups: widget.groups,
        userIndex: userIndex,
        progressValue: progress.value,
        pageController: pageController,
        onPageChanged: (value) {
          if (value == userIndex) return;
          setState(() => userIndex = value);
          _startTimer();
        },
        close: Navigator
            .of(context)
            .pop,
        onTapRight
            : next,
        onTapLeft
            : previous,
      ),
    );
  }
}
