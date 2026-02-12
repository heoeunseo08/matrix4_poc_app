import 'dart:math';

import 'package:cube_3d_poc_app/components/story_progress_bar.dart';
import 'package:cube_3d_poc_app/model/user_story_group.dart';
import 'package:flutter/material.dart';

class CubePageView extends StatefulWidget {
  const CubePageView({
    super.key,
    required this.groups,
    required this.userIndex,
    required this.progressValue,
    required this.pageController,
    this.onPageChanged,
    this.onTapLeft,
    this.onTapRight,
    this.close,
  });

  final List<UserStoryGroup> groups;
  final int userIndex;
  final double progressValue;
  final PageController pageController;
  final ValueChanged<int>? onPageChanged;
  final VoidCallback? onTapLeft;
  final VoidCallback? onTapRight;
  final VoidCallback? close;

  @override
  State<CubePageView> createState() => _CubePageViewState();
}

class _CubePageViewState extends State<CubePageView> {
  double currentPage = 0;

  void _updatePage() =>
      setState(() => currentPage = widget.pageController.page ?? 0);

  @override
  void initState() {
    super.initState();
    currentPage = widget.pageController.initialPage.toDouble();
    widget.pageController.addListener(_updatePage);
  }

  @override
  void dispose() {
    widget.pageController.removeListener(_updatePage);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      controller: widget.pageController,
      itemCount: widget.groups.length,
      onPageChanged: widget.onPageChanged,
      itemBuilder: (context, index) {
        final offset = index - currentPage;

        //바로 다음 페이지가 아니라면 기본 페이지를 보여주겠다!
        if (offset.abs() > 1) return _buildStoryPage(index);

        //회전 각도를 정의한다.
        //이 로직이 어떤 로직이냐면 offset은 실제 우리가 가지고 있는 페이지이다.
        //현재페이지가 0도라면 전페이지는 -180도, 다음 페이지는 180도일 것이다.
        //화면이 우리에게 3D로 돌아가는 것을 보이기 위해서는 반대로 돌아야 할 것 이다.
        //그래서 offset 앞에 -가 붙어지는 것 이다.
        //pi는 회전 각도로 만들기 위해서
        // /2는 180도를 다 돌린다면 그냥 페이지가 반전한다. 그래서 90도만 돌리기 위해 있다.
        //쉽게 거울이 우리 화면을 반전해서 보여주는 것과 비슷하게 생각하면 된다.
        final angle = -offset * pi / 2;

        final matrix = Matrix4.identity()
          ..setEntry(3, 2, 0.001)
          ..rotateY(angle);

        return Transform(
          alignment: (offset < 0) ?Alignment.centerRight :Alignment.centerLeft ,
          transform: matrix,
          child: Opacity(
            opacity: (1 - offset.abs() * 0.3).clamp(0, 1),
            child: _buildStoryPage(index),
          ),
        );
      },
    );
  }

  Widget _buildStoryPage(int index) {
    final group = widget.groups[index];
    final isCurrent = index == widget.userIndex;
    final story = group.stories[group.currentIndex];
    final user = group.user;
    final hasImage = story.imageUrl.isNotEmpty;

    return Stack(
      fit: StackFit.expand,
      children: [
        Container(
          color: Colors.grey.shade900,
          child: hasImage
              ? Image.network(story.imageUrl, fit: BoxFit.cover)
              : story.caption != null
              ? Center(
                  child: Text(
                    story.caption!,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                )
              : SizedBox(),
        ),
        Positioned(
          top: MediaQuery.of(context).padding.top,
          left: 0,
          right: 0,
          child: Column(
            children: [
              StoryProgressBar(
                total: group.stories.length,
                current: group.currentIndex,
                progress: isCurrent ? widget.progressValue : 0,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 32),
                child: Row(
                  children: [
                    ClipOval(
                      child: Container(
                        width: 32,
                        height: 32,
                        color: Colors.grey,
                        alignment: Alignment.center,
                        child: user.profileImageUrl.isNotEmpty
                            ? Image.network(user.profileImageUrl)
                            : const Icon(
                                Icons.account_circle,
                                size: 32,
                                color: Colors.grey,
                              ),
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        user.username,
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: widget.close,
                      icon: Icon(Icons.close),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        if(isCurrent) Row(
          children: [
            Expanded(child: GestureDetector(onTap: widget.onTapLeft, behavior: HitTestBehavior.opaque,)),
            Expanded(child: GestureDetector(onTap: widget.onTapRight, behavior: HitTestBehavior.opaque,)),
          ],
        )
      ],
    );
  }
}
