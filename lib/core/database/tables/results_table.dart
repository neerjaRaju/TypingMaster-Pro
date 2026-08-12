/// Schema definition for the `results` table.
///
/// Every completed practice/test session (English, Hindi, stenography,
/// mock test) writes one row here, which Reports/Analytics later query.
class ResultsTable {
  ResultsTable._();

  static const String tableName = 'results';

  static const String createTableSql = '''
    CREATE TABLE IF NOT EXISTS $tableName (
      id TEXT PRIMARY KEY,
      paragraph_id TEXT NOT NULL,
      module TEXT NOT NULL
        CHECK (module IN ('english', 'hindi', 'stenography', 'mock_test')),
      wpm_gross REAL NOT NULL,
      wpm_net REAL NOT NULL,
      cpm REAL NOT NULL,
      accuracy REAL NOT NULL,
      total_keystrokes INTEGER NOT NULL,
      correct_keystrokes INTEGER NOT NULL,
      error_count INTEGER NOT NULL,
      backspace_count INTEGER NOT NULL,
      duration_seconds INTEGER NOT NULL,
      completed_at INTEGER NOT NULL,
      FOREIGN KEY (paragraph_id) REFERENCES paragraphs (id)
        ON DELETE CASCADE
    );
  ''';

  static const String indexModuleSql = '''
    CREATE INDEX IF NOT EXISTS idx_results_module
      ON $tableName (module);
  ''';

  static const String indexCompletedAtSql = '''
    CREATE INDEX IF NOT EXISTS idx_results_completed_at
      ON $tableName (completed_at);
  ''';
}
