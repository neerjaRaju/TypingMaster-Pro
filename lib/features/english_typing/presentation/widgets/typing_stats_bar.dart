import 'package:flutter/material.dart';

import '../../../../core/utils/typing_calculator.dart';

/// Horizontal row of live stat chips (WPM, accuracy, errors, etc.)
/// shown above/below the typing area during a session.
class TypingStatsBar extends StatelessWidget {
  const TypingStatsBar({super.key, required this.stats});

  final TypingStats stats;

  @override
  Widget build(BuildContext context) {
    final items = <(String, String)>[
      ('Net WPM', stats.wpmNet.toStringAsFixed(1)),
      ('Gross WPM', stats.wpmGross.toStringAsFixed(1)),
      ('CPM', stats.cpm.toStringAsFixed(0)),
      ('Accuracy', '${stats.accuracy.toStringAsFixed(1)}%'),
      ('Errors', '${stats.errorCount}'),
      ('Backspaces', '${stats.backspaceCount}'),
      ('Time', '${stats.elapsedSeconds}s'),
    ];

    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        for (final (label, value) in items) _StatChip(label: label, value: value),
      ],
    );
  }
}

class _StatChip extends StatelessWidget {
  const _StatChip({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            value,
            style: Theme.of(context)
                .textTheme
                .titleLarge
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
          ),
        ],
      ),
    );
  }
}
