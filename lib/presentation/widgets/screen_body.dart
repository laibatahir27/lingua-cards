import 'package:flutter/material.dart';

/// Keeps content readable on wide windows (max 600 wide, centred).
/// Wrap the body of every screen in: ScreenBody(child: ...)
class ScreenBody extends StatelessWidget {
  const ScreenBody({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: child,
          ),
        ),
      );
}
