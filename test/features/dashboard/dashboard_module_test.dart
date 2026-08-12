import 'package:flutter_test/flutter_test.dart';
import 'package:typingmaster_pro/features/dashboard/domain/dashboard_module.dart';

void main() {
  group('DashboardModule.all', () {
    test('has no duplicate ids', () {
      final ids = DashboardModule.all.map((m) => m.id).toList();
      expect(ids.toSet().length, ids.length);
    });

    test('english_typing is available and points at the correct route', () {
      final module =
          DashboardModule.all.firstWhere((m) => m.id == 'english_typing');
      expect(module.isAvailable, isTrue);
      expect(module.route, '/english-typing');
    });

    test('unimplemented modules report unavailable with a null route', () {
      final placeholders = DashboardModule.all.where((m) => m.id != 'english_typing');
      for (final module in placeholders) {
        expect(module.route, isNull, reason: '${module.id} should have no route yet');
        expect(module.isAvailable, isFalse, reason: '${module.id} should be unavailable');
      }
    });
  });
}
