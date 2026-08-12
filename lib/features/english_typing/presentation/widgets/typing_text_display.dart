import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

/// Renders [target] as rich text, coloring each character by whether the
/// corresponding position in [typed] matches, is wrong, or hasn't been
/// reached yet — with the current cursor position highlighted.
class TypingTextDisplay extends StatelessWidget {
  const TypingTextDisplay({
    super.key,
    required this.target,
    required this.typed,
  });

  final String target;
  final String typed;

  @override
  Widget build(BuildContext context) {
    final spans = <TextSpan>[];

    for (var i = 0; i < target.length; i++) {
      Color color;
      TextDecoration? decoration;
      Color? background;

      if (i < typed.length) {
        final isCorrect = typed[i] == target[i];
        color = isCorrect ? AppColors.charCorrect : AppColors.charIncorrect;
        decoration = isCorrect ? null : TextDecoration.underline;
      } else if (i == typed.length) {
        color = AppColors.charPending;
        background = AppColors.charCursorBg;
      } else {
        color = AppColors.charPending;
      }

      spans.add(
        TextSpan(
          text: target[i],
          style: TextStyle(
            color: color,
            decoration: decoration,
            backgroundColor: background,
          ),
        ),
      );
    }

    return SelectionContainer.disabled(
      child: RichText(
        text: TextSpan(
          style: const TextStyle(
            fontSize: 20,
            fontFamily: 'monospace',
            height: 1.6,
          ),
          children: spans,
        ),
      ),
    );
  }
}
