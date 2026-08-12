import 'package:flutter/material.dart';

import '../../domain/dashboard_module.dart';

/// Persistent left-hand navigation rail listing every [DashboardModule].
///
/// Unavailable modules (no route yet) render disabled with a "soon"
/// badge instead of being hidden — so the full planned surface of the
/// app is always visible, matching the spec's module list, even before
/// each one ships.
class DashboardNavRail extends StatelessWidget {
  const DashboardNavRail({
    super.key,
    required this.selectedModuleId,
    required this.onSelect,
  });

  final String? selectedModuleId;
  final ValueChanged<DashboardModule> onSelect;

  int? _indexOf(String moduleId) {
    final index = DashboardModule.all.indexWhere((m) => m.id == moduleId);
    return index < 0 ? null : index;
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return NavigationRail(
      extended: true,
      minExtendedWidth: 220,
      selectedIndex: selectedModuleId == null
          ? null
          : _indexOf(selectedModuleId),
      onDestinationSelected: (index) {
        final module = DashboardModule.all[index];
        if (!module.isAvailable) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('${module.label} is coming soon.')),
          );
          return;
        }
        onSelect(module);
      },
      leading: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: Row(
          children: [
            const SizedBox(width: 12),
            Icon(Icons.speed_outlined, color: scheme.primary, size: 28),
            const SizedBox(width: 12),
            Text(
              'TypingMaster',
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
          ],
        ),
      ),
      destinations: [
        for (final module in DashboardModule.all)
          NavigationRailDestination(
            icon: Icon(module.icon, color: module.isAvailable ? null : scheme.outline),
            label: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  module.label,
                  style: TextStyle(
                    color: module.isAvailable ? null : scheme.outline,
                  ),
                ),
                if (!module.isAvailable) ...[
                  const SizedBox(width: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: scheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      'soon',
                      style: TextStyle(fontSize: 10, color: scheme.outline),
                    ),
                  ),
                ],
              ],
            ),
          ),
      ],
    );
  }
}
