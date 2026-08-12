import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/typing_session_provider.dart';
import '../widgets/typing_stats_bar.dart';
import '../widgets/typing_text_display.dart';

class EnglishTypingScreen extends ConsumerStatefulWidget {
  const EnglishTypingScreen({super.key});

  @override
  ConsumerState<EnglishTypingScreen> createState() => _EnglishTypingScreenState();
}

class _EnglishTypingScreenState extends ConsumerState<EnglishTypingScreen> {
  final _focusNode = FocusNode();
  final _controller = TextEditingController();

  @override
  void dispose() {
    _focusNode.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final paragraphsAsync = ref.watch(typingParagraphsProvider('en'));
    final session = ref.watch(typingSessionProvider);
    final notifier = ref.read(typingSessionProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: const Text('English Typing Practice')),
      body: paragraphsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('Failed to load paragraphs: $err')),
        data: (paragraphs) {
          if (paragraphs.isEmpty) {
            return const Center(
              child: Text('No practice paragraphs yet. Import or add one to begin.'),
            );
          }

          // Auto-select the first paragraph on first build.
          if (session.paragraph == null) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              notifier.loadParagraph(paragraphs.first);
            });
          }

          return Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TypingStatsBar(stats: session.stats),
                const SizedBox(height: 24),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: TypingTextDisplay(
                      target: session.paragraph?.body ?? '',
                      typed: session.typedText,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                TextField(
                  controller: _controller,
                  focusNode: _focusNode,
                  autofocus: true,
                  maxLines: 4,
                  enabled: !session.isComplete,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: 'Start typing here...',
                  ),
                  onChanged: notifier.onTextChanged,
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    if (session.isComplete)
                      FilledButton.icon(
                        icon: const Icon(Icons.check_circle),
                        label: const Text('Session complete — great job!'),
                        onPressed: null,
                      )
                    else
                      OutlinedButton.icon(
                        icon: const Icon(Icons.refresh),
                        label: const Text('Reset'),
                        onPressed: () {
                          _controller.clear();
                          notifier.reset();
                          _focusNode.requestFocus();
                        },
                      ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
