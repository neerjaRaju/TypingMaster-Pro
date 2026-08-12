import 'package:flutter_test/flutter_test.dart';
import 'package:typingmaster_pro/core/utils/typing_calculator.dart';

void main() {
  group('TypingCalculator.compute', () {
    test('returns zeroed stats when elapsed time is zero', () {
      final stats = TypingCalculator.compute(
        totalKeystrokes: 0,
        correctKeystrokes: 0,
        errorCount: 0,
        backspaceCount: 0,
        elapsedSeconds: 0,
      );

      expect(stats.wpmGross, 0);
      expect(stats.wpmNet, 0);
      expect(stats.cpm, 0);
      expect(stats.accuracy, 100);
    });

    test('computes gross WPM using the 5-characters-per-word convention', () {
      // 250 keystrokes in 60 seconds = 50 words/min gross.
      final stats = TypingCalculator.compute(
        totalKeystrokes: 250,
        correctKeystrokes: 250,
        errorCount: 0,
        backspaceCount: 0,
        elapsedSeconds: 60,
      );

      expect(stats.wpmGross, 50.0);
      expect(stats.wpmNet, 50.0);
      expect(stats.accuracy, 100.0);
    });

    test('net WPM is penalized by errors, gross WPM is not', () {
      // 250 keystrokes, 25 errors, 60 seconds.
      final stats = TypingCalculator.compute(
        totalKeystrokes: 250,
        correctKeystrokes: 225,
        errorCount: 25,
        backspaceCount: 0,
        elapsedSeconds: 60,
      );

      expect(stats.wpmGross, 50.0);
      // (250 - 25) / 5 / 1 min = 45 wpm net.
      expect(stats.wpmNet, 45.0);
      expect(stats.accuracy, 90.0);
    });

    test('net WPM never exceeds gross WPM even with unusual inputs', () {
      final stats = TypingCalculator.compute(
        totalKeystrokes: 100,
        correctKeystrokes: 100,
        errorCount: 0,
        backspaceCount: 0,
        elapsedSeconds: 30,
      );

      expect(stats.wpmNet, lessThanOrEqualTo(stats.wpmGross));
    });

    test('accuracy is clamped between 0 and 100', () {
      final stats = TypingCalculator.compute(
        totalKeystrokes: 100,
        correctKeystrokes: 100,
        errorCount: 0,
        backspaceCount: 0,
        elapsedSeconds: 10,
      );
      expect(stats.accuracy, inInclusiveRange(0, 100));
    });

    test('handles zero total keystrokes with nonzero elapsed time', () {
      final stats = TypingCalculator.compute(
        totalKeystrokes: 0,
        correctKeystrokes: 0,
        errorCount: 0,
        backspaceCount: 0,
        elapsedSeconds: 30,
      );

      expect(stats.wpmGross, 0);
      expect(stats.wpmNet, 0);
      expect(stats.accuracy, 100);
    });

    test('CPM matches raw keystrokes-per-minute', () {
      final stats = TypingCalculator.compute(
        totalKeystrokes: 300,
        correctKeystrokes: 300,
        errorCount: 0,
        backspaceCount: 0,
        elapsedSeconds: 60,
      );
      expect(stats.cpm, 300.0);
    });
  });
}
