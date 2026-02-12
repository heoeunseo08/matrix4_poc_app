import 'package:flutter/material.dart';

class StoryProgressBar extends StatelessWidget {
  const StoryProgressBar({super.key, required this.total, required this.current, required this.progress});

  final int total;
  final int current;
  final double progress;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(8),
      child: Row(
        children: List.generate(total, (index) {
          final value = index < current
              ? 1.0
              : (index == current ? progress : 0.0);

          return Expanded(
            child: Container(
              height: 2.5,
              margin: EdgeInsets.symmetric(horizontal: 2),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(2),
                color: Colors.white24,
              ),
              alignment: Alignment.centerLeft,
              child: FractionallySizedBox(
                widthFactor: value.clamp(0, 1),
                heightFactor: 1.0,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(2),
                    color: Colors.white,
                  ),
                  child: SizedBox.expand(),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
