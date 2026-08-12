import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../database/database_helper.dart';

/// Provides the singleton [DatabaseHelper] once it has finished opening.
///
/// Overridden in `main.dart` with a value provider after the async
/// `DatabaseHelper.open()` completes, so downstream repositories can
/// read it synchronously via `ref.watch(databaseHelperProvider)`.
final databaseHelperProvider = Provider<DatabaseHelper>((ref) {
  throw UnimplementedError(
    'databaseHelperProvider must be overridden in main.dart after '
    'DatabaseHelper.open() completes.',
  );
});
