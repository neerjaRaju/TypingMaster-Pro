import '../../../../core/utils/typing_calculator.dart';

/// A persisted record of one completed typing session.
class TypingResult {
  const TypingResult({
    required this.id,
    required this.paragraphId,
    required this.module,
    required this.stats,
    required this.completedAt,
  });

  final String id;
  final String paragraphId;
  final String module; // 'english' | 'hindi' | 'stenography' | 'mock_test'
  final TypingStats stats;
  final DateTime completedAt;

  Map<String, Object?> toRow() => {
        'id': id,
        'paragraph_id': paragraphId,
        'module': module,
        'wpm_gross': stats.wpmGross,
        'wpm_net': stats.wpmNet,
        'cpm': stats.cpm,
        'accuracy': stats.accuracy,
        'total_keystrokes': stats.totalKeystrokes,
        'correct_keystrokes': stats.correctKeystrokes,
        'error_count': stats.errorCount,
        'backspace_count': stats.backspaceCount,
        'duration_seconds': stats.elapsedSeconds,
        'completed_at': completedAt.millisecondsSinceEpoch,
      };

  factory TypingResult.fromRow(Map<String, Object?> row) {
    return TypingResult(
      id: row['id'] as String,
      paragraphId: row['paragraph_id'] as String,
      module: row['module'] as String,
      stats: TypingStats(
        wpmGross: (row['wpm_gross'] as num).toDouble(),
        wpmNet: (row['wpm_net'] as num).toDouble(),
        cpm: (row['cpm'] as num).toDouble(),
        accuracy: (row['accuracy'] as num).toDouble(),
        totalKeystrokes: row['total_keystrokes'] as int,
        correctKeystrokes: row['correct_keystrokes'] as int,
        errorCount: row['error_count'] as int,
        backspaceCount: row['backspace_count'] as int,
        elapsedSeconds: row['duration_seconds'] as int,
      ),
      completedAt:
          DateTime.fromMillisecondsSinceEpoch(row['completed_at'] as int),
    );
  }
}
