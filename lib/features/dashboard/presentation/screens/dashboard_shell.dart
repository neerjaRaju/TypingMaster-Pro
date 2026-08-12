import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../domain/dashboard_module.dart';
import '../widgets/dashboard_nav_rail.dart';

/// Wraps every route's [child] with a persistent [DashboardNavRail],
/// so navigating between modules never rebuilds the rail or loses its
/// state — this is registered as a `ShellRoute` builder in [AppRouter].
class DashboardShell extends StatelessWidget {
  const DashboardShell({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).matchedLocation;
    final matches = DashboardModule.all.where((m) => m.route == location);
    final selected = matches.isEmpty ? null : matches.first.id;

    return Scaffold(
      body: Row(
        children: [
          DashboardNavRail(
            selectedModuleId: selected,
            onSelect: (module) {
              if (module.route != null) context.go(module.route!);
            },
          ),
          const VerticalDivider(width: 1),
          Expanded(child: child),
        ],
      ),
    );
  }
}
