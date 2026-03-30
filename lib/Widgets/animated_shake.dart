import 'package:flutter/material.dart';

class AnimatedShake extends StatelessWidget {
  final Widget child;
  final bool shake;

  const AnimatedShake({
    super.key,
    required this.child,
    required this.shake,
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: shake ? 1 : 0),
      duration: const Duration(milliseconds: 300),
      builder: (context, value, child) {
        return Transform.translate(
          offset: Offset(10 * (value % 2 == 0 ? -1 : 1), 0),
          child: child,
        );
      },
      child: child,
    );
  }
}
