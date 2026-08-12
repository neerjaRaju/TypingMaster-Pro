/// Central place for app-wide constant values.
///
/// Keeping these in one file avoids magic numbers/strings scattered
/// across features and makes tuning (e.g. exam durations) a one-line change.
class AppConstants {
  AppConstants._();

  static const String appName = 'TypingMaster Pro';
  static const String appVersion = '0.1.0';

  // Database
  static const String databaseName = 'typingmaster_pro.db';
  static const int databaseVersion = 1;

  // Typing engine
  static const int defaultSessionDurationSeconds = 300; // 5 minutes
  static const int minWordsForValidResult = 5;

  // A "word" for WPM purposes is defined as 5 characters (industry standard),
  // matching how most competitive/exam typing tools compute gross speed.
  static const int charsPerWord = 5;

  // Persistence keys
  static const String prefThemeMode = 'pref_theme_mode';
  static const String prefKeyboardLayout = 'pref_keyboard_layout';
}
