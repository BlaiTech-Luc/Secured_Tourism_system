import 'package:flutter/material.dart';

class AppBars extends StatelessWidget implements PreferredSizeWidget {
  const AppBars({
    super.key,
    this.onSkip,
  });

  final VoidCallback? onSkip;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: const Text('TourMe'),
      actions: [
        if (onSkip != null)
          TextButton(
            onPressed: onSkip,
            child: const Text('Skip'),
          ),
      ],
    );
  }
}
