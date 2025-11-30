import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class AnimateListItem extends StatelessWidget {
  final int index;
  final Widget child;

  const AnimateListItem({super.key, required this.index, required this.child});

  @override
  Widget build(BuildContext context) {
    return Animate(
      autoPlay: true,
      delay: Duration(milliseconds: 75 * index),
      effects: [
        FadeEffect(),
        MoveEffect(begin: const Offset(20, 0), end: Offset.zero),
      ],
      child: child,
    );
  }
}
