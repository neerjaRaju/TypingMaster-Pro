import 'package:sqlite3/sqlite3.dart';

import '../../../../core/database/tables/paragraphs_table.dart';
import '../../../../core/database/tables/results_table.dart';
import '../../domain/repositories/typing_repository.dart';
import '../models/typing_paragraph.dart';
import '../models/typing_result.dart';

/// Concrete [TypingRepository] backed by the app's SQLite database.
class TypingRepositoryImpl implements TypingRepository {
  TypingRepositoryImpl(this._db);

  final Database _db;

  @override
  Future<List<TypingParagraph>> getParagraphs({String language = 'en'}) async {
    final rows = _db.select(
      'SELECT * FROM ${ParagraphsTable.tableName} WHERE language = ? '
      'ORDER BY created_at DESC;',
      [language],
    );
    return rows.map(TypingParagraph.fromRow).toList();
  }

  @override
  Future<TypingParagraph?> getParagraphById(String id) async {
    final rows = _db.select(
      'SELECT * FROM ${ParagraphsTable.tableName} WHERE id = ? LIMIT 1;',
      [id],
    );
    if (rows.isEmpty) return null;
    return TypingParagraph.fromRow(rows.first);
  }

  @override
  Future<void> saveResult(TypingResult result) async {
    final row = result.toRow();
    _db.execute(
      'INSERT INTO ${ResultsTable.tableName} '
      '(id, paragraph_id, module, wpm_gross, wpm_net, cpm, accuracy, '
      'total_keystrokes, correct_keystrokes, error_count, backspace_count, '
      'duration_seconds, completed_at) '
      'VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?);',
      [
        row['id'],
        row['paragraph_id'],
        row['module'],
        row['wpm_gross'],
        row['wpm_net'],
        row['cpm'],
        row['accuracy'],
        row['total_keystrokes'],
        row['correct_keystrokes'],
        row['error_count'],
        row['backspace_count'],
        row['duration_seconds'],
        row['completed_at'],
      ],
    );
  }

  @override
  Future<List<TypingResult>> getResultsForModule(String module) async {
    final rows = _db.select(
      'SELECT * FROM ${ResultsTable.tableName} WHERE module = ? '
      'ORDER BY completed_at DESC;',
      [module],
    );
    return rows.map(TypingResult.fromRow).toList();
  }
}
