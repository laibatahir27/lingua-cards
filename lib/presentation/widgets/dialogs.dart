import 'package:flutter/material.dart';

/// Short message at the bottom ("Saved", "Coming soon"...).
void showInfo(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}

/// Small popup with a text field. Returns the typed text (or null if cancelled).
Future<String?> askText(
  BuildContext context, {
  required String title,
  String initial = '',
  String? hint,
  TextInputType? keyboardType,
}) {
  final controller = TextEditingController(text: initial);
  return showDialog<String>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(title),
      content: TextField(
        controller: controller,
        autofocus: true,
        keyboardType: keyboardType,
        decoration: InputDecoration(hintText: hint),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(ctx, controller.text.trim()),
          child: const Text('OK'),
        ),
      ],
    ),
  );
}

/// Yes / No popup. Returns true only if the confirm button is tapped.
Future<bool> askConfirm(
  BuildContext context, {
  required String title,
  String confirmLabel = 'OK',
}) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(title),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx, false),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(ctx, true),
          child: Text(confirmLabel),
        ),
      ],
    ),
  );
  return result ?? false;
}

/// Pick one option from a list.
Future<String?> askChoice(
  BuildContext context, {
  required String title,
  required List<String> options,
  String? selected,
}) {
  return showDialog<String>(
    context: context,
    builder: (ctx) => SimpleDialog(
      title: Text(title),
      children: [
        for (final o in options)
          SimpleDialogOption(
            onPressed: () => Navigator.pop(ctx, o),
            child: Row(
              children: [
                Expanded(child: Text(o)),
                if (o == selected) const Icon(Icons.check),
              ],
            ),
          ),
      ],
    ),
  );
}

/// Pick many options from a list.
Future<Set<String>?> askMulti(
  BuildContext context, {
  required String title,
  required List<String> options,
  required Set<String> selected,
}) {
  final current = <String>{...selected};
  return showDialog<Set<String>>(
    context: context,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setState) => AlertDialog(
        title: Text(title),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final o in options)
              CheckboxListTile(
                title: Text(o),
                value: current.contains(o),
                onChanged: (on) => setState(() {
                  on == true ? current.add(o) : current.remove(o);
                }),
              ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, current),
            child: const Text('OK'),
          ),
        ],
      ),
    ),
  );
}