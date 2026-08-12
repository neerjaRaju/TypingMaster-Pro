import '../../data/models/typing_paragraph.dart';
import '../../data/models/typing_result.dart';

/// Domain-facing contract for typing data access.
///
/// The presentation layer depends on this abstraction, not on
/// [TypingRepositoryImpl] or SQLite directly, so the data source can be
/// swapped (e.g. for tests, or a future cloud sync backend) without
/// touching UI or providers.
abstract class TypingRepository {
  Future<List<TypingParagraph>> getParagraphs({String language = 'en'});
  Future<TypingParagraph?> getParagraphById(String id);
  Future<void> saveResult(TypingResult result);
  Future<List<TypingResult>> getResultsForModule(String module);
}
