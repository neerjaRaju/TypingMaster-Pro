import 'package:flutter/material.dart';

import '../../domain/dashboard_module.dart';

/// Card grid shown on the dashboard home route — a bigger, more
/// descriptive entry point than the rail, useful on first launch or
/// after finishing a session.
class ModuleLauncherGrid extends StatelessWidget {
  const ModuleLauncherGrid({super.key, required this.onSelect});

  final ValueChanged<DashboardModule> onSelect;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth ~/ 260;
        return GridView.count(
          crossAxisCount: columns.clamp(1, 4),
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 1.3,
          children: [
            for (final module in DashboardModule.all)
              _ModuleCard(module: module, onTap: () => _handleTap(context, module)),
          ],
        );
      },
    );
  }

  void _handleTap(BuildContext context, DashboardModule module) {
    if (!module.isAvailable) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${module.label} is coming soon.')),
      );
      return;
    }
    onSelect(module);
  }
}

class _ModuleCard extends StatelessWidget {
  const _ModuleCard({required this.module, required this.onTap});

  final DashboardModule module;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final available = module.isAvailable;

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                module.icon,
                size: 32,
                color: available ? scheme.primary : scheme.outline,
              ),
              const Spacer(),
              Text(
                module.label,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: available ? null : scheme.outline,
                    ),
              ),
              const SizedBox(height: 6),
              Text(
                module.description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
              ),
              if (!available) ...[
                const SizedBox(height: 10),
                Text(
                  'Coming soon',
                  style: TextStyle(fontSize: 11, color: scheme.outline),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
