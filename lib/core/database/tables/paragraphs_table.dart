/// Schema definition for the `paragraphs` table.
///
/// Stores the practice text corpus (built-in + user-imported) shared by
/// English and Hindi typing modules.
class ParagraphsTable {
  ParagraphsTable._();

  static const String tableName = 'paragraphs';

  static const String createTableSql = '''
    CREATE TABLE IF NOT EXISTS $tableName (
      id TEXT PRIMARY KEY,
      language TEXT NOT NULL CHECK (language IN ('en', 'hi')),
      layout TEXT,
      title TEXT NOT NULL,
      body TEXT NOT NULL,
      difficulty TEXT NOT NULL DEFAULT 'medium'
        CHECK (difficulty IN ('easy', 'medium', 'hard')),
      source TEXT NOT NULL DEFAULT 'builtin'
        CHECK (source IN ('builtin', 'imported', 'custom')),
      created_at INTEGER NOT NULL
    );
  ''';

  static const String indexLanguageSql = '''
    CREATE INDEX IF NOT EXISTS idx_paragraphs_language
      ON $tableName (language);
  ''';
}
