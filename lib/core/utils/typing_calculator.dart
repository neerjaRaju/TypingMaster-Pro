import '../constants/app_constants.dart';

/// Immutable snapshot of typing performance at a point in time.
class TypingStats {
  const TypingStats({
    required this.wpmGross,
    required this.wpmNet,
    required this.cpm,
    required this.accuracy,
    required this.totalKeystrokes,
    required this.correctKeystrokes,
    required this.errorCount,
    required this.backspaceCount,
    required this.elapsedSeconds,
  });

  final double wpmGross;
  final double wpmNet;
  final double cpm;
  final double accuracy;
  final int totalKeystrokes;
  final int correctKeystrokes;
  final int errorCount;
  final int backspaceCount;
  final int elapsedSeconds;

  static const zero = TypingStats(
    wpmGross: 0,
    wpmNet: 0,
    cpm: 0,
    accuracy: 100,
    totalKeystrokes: 0,
    correctKeystrokes: 0,
    errorCount: 0,
    backspaceCount: 0,
    elapsedSeconds: 0,
  );
}

/// Pure calculation logic for typing speed/accuracy.
///
/// Kept free of Flutter and Riverpod imports so it can be unit tested
/// in isolation and reused by English, Hindi, and mock-test modules.
class TypingCalculator {
  const TypingCalculator._();

  /// Computes stats from raw counters.
  ///
  /// - Gross WPM counts every keystroke typed (including ones later
  ///   corrected), matching how most exam bodies define "speed".
  /// - Net WPM subtracts errors, penalizing inaccurate typing — this is
  ///   the number most typing certifications actually grade on.
  static TypingStats compute({
    required int totalKeystrokes,
    required int correctKeystrokes,
    required int errorCount,
    required int backspaceCount,
    required int elapsedSeconds,
  }) {
    if (elapsedSeconds <= 0 || totalKeystrokes == 0) {
      return TypingStats(
        wpmGross: 0,
        wpmNet: 0,
        cpm: 0,
        accuracy: totalKeystrokes == 0 ? 100 : _accuracy(correctKeystrokes, totalKeystrokes),
        totalKeystrokes: totalKeystrokes,
        correctKeystrokes: correctKeystrokes,
        errorCount: errorCount,
        backspaceCount: backspaceCount,
        elapsedSeconds: elapsedSeconds,
      );
    }

    final minutes = elapsedSeconds / 60.0;
    final grossWords = totalKeystrokes / AppConstants.charsPerWord;
    final netWords =
        (totalKeystrokes - errorCount) / AppConstants.charsPerWord;

    final wpmGross = grossWords / minutes;
    // Net WPM should never report faster than gross, and never negative.
    final wpmNet = (netWords / minutes).clamp(0, wpmGross).toDouble();
    final cpm = totalKeystrokes / minutes;
    final accuracy = _accuracy(correctKeystrokes, totalKeystrokes);

    return TypingStats(
      wpmGross: _round1(wpmGross),
      wpmNet: _round1(wpmNet),
      cpm: _round1(cpm),
      accuracy: _round1(accuracy),
      totalKeystrokes: totalKeystrokes,
      correctKeystrokes: correctKeystrokes,
      errorCount: errorCount,
      backspaceCount: backspaceCount,
      elapsedSeconds: elapsedSeconds,
    );
  }

  static double _accuracy(int correct, int total) {
    if (total == 0) return 100;
    return (correct / total * 100).clamp(0, 100).toDouble();
  }

  static double _round1(double v) => (v * 10).round() / 10;
}
