/// A block of practice text plus its metadata.
///
/// Deliberately a plain Dart class (not freezed) here to keep this
/// scaffold dependency-light; can be migrated to freezed once codegen
/// is wired into CI.
class TypingParagraph {
  const TypingParagraph({
    required this.id,
    required this.language,
    required this.title,
    required this.body,
    required this.difficulty,
    required this.source,
    this.layout,
  });

  final String id;
  final String language; // 'en' | 'hi'
  final String? layout; // Hindi layout name, null for English
  final String title;
  final String body;
  final String difficulty; // 'easy' | 'medium' | 'hard'
  final String source; // 'builtin' | 'imported' | 'custom'

  factory TypingParagraph.fromRow(Map<String, Object?> row) {
    return TypingParagraph(
      id: row['id'] as String,
      language: row['language'] as String,
      layout: row['layout'] as String?,
      title: row['title'] as String,
      body: row['body'] as String,
      difficulty: row['difficulty'] as String,
      source: row['source'] as String,
    );
  }

  Map<String, Object?> toRow() => {
        'id': id,
        'language': language,
        'layout': layout,
        'title': title,
        'body': body,
        'difficulty': difficulty,
        'source': source,
        'created_at': DateTime.now().millisecondsSinceEpoch,
      };
}
