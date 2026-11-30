import 'package:flutter/material.dart';
import '../../data/sample_data.dart';
import '../../app/spacing.dart';

/// EN | UR | AR | FR chips (used on Deck Detail and Study).
class LanguageChips extends StatelessWidget {
  const LanguageChips({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final String selected;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) => Wrap(
        spacing: Gap.s,
        children: [
          for (final code in languageCodes)
            ChoiceChip(
              label: Text(code),
              selected: selected == code,
              onSelected: (_) => onSelected(code),
            ),
        ],
      );
}