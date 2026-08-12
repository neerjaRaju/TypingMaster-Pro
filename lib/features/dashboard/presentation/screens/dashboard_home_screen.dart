import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../widgets/module_launcher_grid.dart';

/// Landing screen at `/` — greets the user and shows the module launcher.
/// Session history/streaks will surface here too once Reports lands.
class DashboardHomeScreen extends StatelessWidget {
  const DashboardHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Welcome back',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 4),
            Text(
              'Pick a module to start practicing.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: ModuleLauncherGrid(
                onSelect: (module) => context.go(module.route!),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
