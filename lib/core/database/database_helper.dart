import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqlite3/sqlite3.dart';

import '../constants/app_constants.dart';
import 'tables/paragraphs_table.dart';
import 'tables/results_table.dart';

/// Owns the single [Database] connection for the app and applies
/// versioned schema migrations on startup.
///
/// Other features should depend on this via [databaseHelperProvider]
/// (see core/di/providers.dart) rather than opening their own connection.
class DatabaseHelper {
  DatabaseHelper._(this._db);

  final Database _db;

  Database get db => _db;

  static Future<DatabaseHelper> open() async {
    final dir = await getApplicationSupportDirectory();
    final dbDir = Directory(dir.path);
    if (!await dbDir.exists()) {
      await dbDir.create(recursive: true);
    }
    final dbPath = p.join(dbDir.path, AppConstants.databaseName);

    final db = sqlite3.open(dbPath);
    db.execute('PRAGMA foreign_keys = ON;');

    final helper = DatabaseHelper._(db);
    helper._migrate();
    return helper;
  }

  /// Applies schema creation/updates based on `user_version`.
  ///
  /// New tables should be added as a new `if (current < N)` block that
  /// bumps `PRAGMA user_version` to N, so upgrades on existing user
  /// databases are additive and never destructive.
  void _migrate() {
    final current =
        _db.select('PRAGMA user_version;').first['user_version'] as int;

    if (current < 1) {
      _db.execute(ParagraphsTable.createTableSql);
      _db.execute(ParagraphsTable.indexLanguageSql);
      _db.execute(ResultsTable.createTableSql);
      _db.execute(ResultsTable.indexModuleSql);
      _db.execute(ResultsTable.indexCompletedAtSql);
      _db.execute('PRAGMA user_version = 1;');
    }
  }

  void close() => _db.dispose();
}
