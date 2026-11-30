import 'package:flutter/material.dart';

/// Shared list card (title, optional subtitle, optional leading/trailing).
class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.title,
    this.subtitle,
    this.leading,
    this.trailing,
    this.onTap,
  });

  final String title;
  final String? subtitle;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Card(
        child: ListTile(
          leading: leading,
          title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: subtitle == null ? null : Text(subtitle!),
          trailing: trailing ?? (onTap == null ? null : const Icon(Icons.chevron_right)),
          onTap: onTap,
        ),
      );
}