import 'package:flutter/material.dart';
import '../../app/spacing.dart';

/// Empty picture box (no image files yet). Shows an icon and optional label.
class ImagePlaceholder extends StatelessWidget {
  const ImagePlaceholder({
    super.key,
    this.label,
    this.icon = Icons.image_outlined,
    this.height,
  });

  final String? label;
  final IconData icon;
  final double? height;

  @override
  Widget build(BuildContext context) => Container(
        height: height,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          border: Border.all(color: Theme.of(context).colorScheme.outline),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon),
            if (label != null) ...[
              const SizedBox(height: Gap.s),
              Text(label!, textAlign: TextAlign.center),
            ],
          ],
        ),
      );
}