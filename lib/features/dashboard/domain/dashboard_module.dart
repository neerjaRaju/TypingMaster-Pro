import 'package:flutter/material.dart';

/// Describes one entry in the module launcher / navigation rail.
///
/// `route` is null for modules not yet implemented — the UI shows them
/// as disabled ("coming soon") rather than routing to a broken screen.
/// Add a route here the same commit a module's screen is wired up in
/// `AppRouter`, so the launcher never links to something that doesn't
/// exist yet.
class DashboardModule {
  const DashboardModule({
    required this.id,
    required this.label,
    required this.icon,
    required this.description,
    this.route,
  });

  final String id;
  final String label;
  final IconData icon;
  final String description;
  final String? route;

  bool get isAvailable => route != null;

  static const List<DashboardModule> all = [
    DashboardModule(
      id: 'english_typing',
      label: 'English Typing',
      icon: Icons.keyboard_alt_outlined,
      description: 'Paragraph, word, and sentence practice with live WPM/accuracy.',
      route: '/english-typing',
    ),
    DashboardModule(
      id: 'hindi_typing',
      label: 'Hindi Typing',
      icon: Icons.translate_outlined,
      description: 'Unicode, Remington Gail, KrutiDev, and Inscript layouts.',
    ),
    DashboardModule(
      id: 'stenography',
      label: 'Stenography',
      icon: Icons.mic_outlined,
      description: 'Audio dictation practice with variable playback speed.',
    ),
    DashboardModule(
      id: 'mock_tests',
      label: 'Mock Tests',
      icon: Icons.assignment_outlined,
      description: 'Timed exam presets modeled on common exam formats.',
    ),
    DashboardModule(
      id: 'reports',
      label: 'Reports',
      icon: Icons.insights_outlined,
      description: 'Progress graphs, accuracy trends, and PDF exports.',
    ),
    DashboardModule(
      id: 'settings',
      label: 'Settings',
      icon: Icons.settings_outlined,
      description: 'Theme, keyboard layout, and license preferences.',
    ),
  ];
}
