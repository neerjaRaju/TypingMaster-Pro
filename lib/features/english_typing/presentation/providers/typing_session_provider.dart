import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/di/providers.dart';
import '../../../../core/utils/typing_calculator.dart';
import '../../data/models/typing_paragraph.dart';
import '../../data/models/typing_result.dart';
import '../../data/repositories/typing_repository_impl.dart';
import '../../domain/repositories/typing_repository.dart';

/// DI: exposes the concrete repository behind the domain interface.
final typingRepositoryProvider = Provider<TypingRepository>((ref) {
  final helper = ref.watch(databaseHelperProvider);
  return TypingRepositoryImpl(helper.db);
});

/// Immutable state for an in-progress or completed typing session.
class TypingSessionState {
  const TypingSessionState({
    required this.paragraph,
    required this.typedText,
    required this.stats,
    required this.isRunning,
    required this.isComplete,
    required this.startedAt,
  });

  final TypingParagraph? paragraph;
  final String typedText;
  final TypingStats stats;
  final bool isRunning;
  final bool isComplete;
  final DateTime? startedAt;

  factory TypingSessionState.initial() => const TypingSessionState(
        paragraph: null,
        typedText: '',
        stats: TypingStats.zero,
        isRunning: false,
        isComplete: false,
        startedAt: null,
      );

  TypingSessionState copyWith({
    TypingParagraph? paragraph,
    String? typedText,
    TypingStats? stats,
    bool? isRunning,
    bool? isComplete,
    DateTime? startedAt,
  }) {
    return TypingSessionState(
      paragraph: paragraph ?? this.paragraph,
      typedText: typedText ?? this.typedText,
      stats: stats ?? this.stats,
      isRunning: isRunning ?? this.isRunning,
      isComplete: isComplete ?? this.isComplete,
      startedAt: startedAt ?? this.startedAt,
    );
  }
}

/// Drives a single typing practice session: tracks keystrokes against the
/// target paragraph, recomputes live stats every tick, and persists the
/// result on completion.
///
/// Kept as the single source of truth for session state so the screen
/// stays a thin, stateless consumer of `ref.watch`.
class TypingSessionNotifier extends StateNotifier<TypingSessionState> {
  TypingSessionNotifier(this._repository) : super(TypingSessionState.initial());

  final TypingRepository _repository;
  Timer? _ticker;

  int _correctKeystrokes = 0;
  int _errorCount = 0;
  int _backspaceCount = 0;

  void loadParagraph(TypingParagraph paragraph) {
    _ticker?.cancel();
    _correctKeystrokes = 0;
    _errorCount = 0;
    _backspaceCount = 0;
    state = TypingSessionState.initial().copyWith(paragraph: paragraph);
  }

  /// Called on every keystroke from the input widget with the full
  /// current text (simpler and more robust than diffing individual
  /// key events, and matches how paste/IME input arrives).
  void onTextChanged(String newText) {
    final paragraph = state.paragraph;
    if (paragraph == null || state.isComplete) return;

    if (!state.isRunning) {
      _startTimer();
    }

    if (newText.length < state.typedText.length) {
      _backspaceCount++;
    }

    _recomputeAccuracy(newText, paragraph.body);
    final elapsed = state.startedAt == null
        ? 0
        : DateTime.now().difference(state.startedAt!).inSeconds;

    final stats = TypingCalculator.compute(
      totalKeystrokes: newText.length,
      correctKeystrokes: _correctKeystrokes,
      errorCount: _errorCount,
      backspaceCount: _backspaceCount,
      elapsedSeconds: elapsed,
    );

    final isComplete = newText.length >= paragraph.body.length;

    state = state.copyWith(typedText: newText, stats: stats, isComplete: isComplete);

    if (isComplete) {
      _finish();
    }
  }

  void _recomputeAccuracy(String typed, String target) {
    var correct = 0;
    var errors = 0;
    final len = typed.length < target.length ? typed.length : target.length;
    for (var i = 0; i < len; i++) {
      if (typed[i] == target[i]) {
        correct++;
      } else {
        errors++;
      }
    }
    _correctKeystrokes = correct;
    _errorCount = errors;
  }

  void _startTimer() {
    final now = DateTime.now();
    state = state.copyWith(isRunning: true, startedAt: now);
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (state.startedAt == null) return;
      final elapsed = DateTime.now().difference(state.startedAt!).inSeconds;
      final stats = TypingCalculator.compute(
        totalKeystrokes: state.typedText.length,
        correctKeystrokes: _correctKeystrokes,
        errorCount: _errorCount,
        backspaceCount: _backspaceCount,
        elapsedSeconds: elapsed,
      );
      state = state.copyWith(stats: stats);
    });
  }

  Future<void> _finish() async {
    _ticker?.cancel();
    state = state.copyWith(isRunning: false);

    final paragraph = state.paragraph;
    if (paragraph == null) return;

    final result = TypingResult(
      id: const Uuid().v4(),
      paragraphId: paragraph.id,
      module: 'english',
      stats: state.stats,
      completedAt: DateTime.now(),
    );
    await _repository.saveResult(result);
  }

  void reset() {
    _ticker?.cancel();
    final paragraph = state.paragraph;
    _correctKeystrokes = 0;
    _errorCount = 0;
    _backspaceCount = 0;
    state = TypingSessionState.initial().copyWith(paragraph: paragraph);
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }
}

final typingSessionProvider =
    StateNotifierProvider<TypingSessionNotifier, TypingSessionState>((ref) {
  final repo = ref.watch(typingRepositoryProvider);
  return TypingSessionNotifier(repo);
});

/// Loads the paragraph list for practice selection.
final typingParagraphsProvider =
    FutureProvider.family<List<TypingParagraph>, String>((ref, language) {
  final repo = ref.watch(typingRepositoryProvider);
  return repo.getParagraphs(language: language);
});
