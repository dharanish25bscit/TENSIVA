import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/tenses_data.dart';
import '../models/tense_models.dart';

class AppStateProvider extends ChangeNotifier {
  static const String _kNameKey = 'tensiva_display_name';
  static const String _kDarkKey = 'tensiva_dark_mode';
  static const String _kCompletedKey = 'tensiva_completed_tenses';
  static const String _kBookmarkedKey = 'tensiva_bookmarked_tenses';
  static const String _kResultsKey = 'tensiva_quiz_results';
  static const String _kStreakKey = 'tensiva_streak_days';
  static const String _kLastStudyKey = 'tensiva_last_study_day';
  static const String _kAnsweredKey = 'tensiva_total_answered';
  static const String _kCorrectKey = 'tensiva_total_correct';

  String _displayName = 'Learner';
  bool _isDarkMode = false;
  final Set<String> _completedTenseIds = {};
  final Set<String> _bookmarkedTenseIds = {};
  final List<QuizResult> _quizResults = [];
  int _streakDays = 1;
  String? _lastStudyDay;
  int _totalAnswered = 0;
  int _totalCorrect = 0;
  int _currentTabIndex = 0;
  TenseCategory? _pendingLessonFilter;
  bool _isLoaded = false;

  String get displayName => _displayName;
  bool get isDarkMode => _isDarkMode;
  ThemeMode get themeMode => _isDarkMode ? ThemeMode.dark : ThemeMode.light;
  Set<String> get completedTenseIds => Set.unmodifiable(_completedTenseIds);
  Set<String> get bookmarkedTenseIds => Set.unmodifiable(_bookmarkedTenseIds);
  List<QuizResult> get quizResults => List.unmodifiable(_quizResults);
  int get streakDays => _streakDays;
  int get totalAnswered => _totalAnswered;
  int get totalCorrect => _totalCorrect;
  int get currentTabIndex => _currentTabIndex;
  TenseCategory? get pendingLessonFilter => _pendingLessonFilter;
  bool get isLoaded => _isLoaded;

  int get completedCount => _completedTenseIds.length;
  int get totalTensesCount => kTenses.length;
  double get overallProgress =>
      totalTensesCount == 0 ? 0 : completedCount / totalTensesCount;
  double get overallAccuracy =>
      _totalAnswered == 0 ? 0 : _totalCorrect / _totalAnswered;

  int completedInCategory(TenseCategory category) {
    return kTenses
        .where((t) => t.category == category && _completedTenseIds.contains(t.id))
        .length;
  }

  double categoryProgress(TenseCategory category) {
    final total = kTenses.where((t) => t.category == category).length;
    if (total == 0) return 0;
    return completedInCategory(category) / total;
  }

  TenseItem get nextRecommendedTense {
    return kTenses.firstWhere(
      (t) => !_completedTenseIds.contains(t.id),
      orElse: () => kTenses.first,
    );
  }

  Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _displayName = prefs.getString(_kNameKey) ?? 'Learner';
      _isDarkMode = prefs.getBool(_kDarkKey) ?? false;
      _completedTenseIds
        ..clear()
        ..addAll(prefs.getStringList(_kCompletedKey) ?? const []);
      _bookmarkedTenseIds
        ..clear()
        ..addAll(prefs.getStringList(_kBookmarkedKey) ?? const []);
      _streakDays = prefs.getInt(_kStreakKey) ?? 1;
      _lastStudyDay = prefs.getString(_kLastStudyKey);
      _totalAnswered = prefs.getInt(_kAnsweredKey) ?? 0;
      _totalCorrect = prefs.getInt(_kCorrectKey) ?? 0;

      final rawResults = prefs.getStringList(_kResultsKey) ?? const [];
      _quizResults.clear();
      for (final item in rawResults) {
        try {
          final map = jsonDecode(item) as Map<String, dynamic>;
          _quizResults.add(QuizResult.fromJson(map));
        } catch (_) {
          // Ignore malformed legacy entry.
        }
      }
      _isLoaded = true;
      notifyListeners();
    } catch (_) {
      _isLoaded = true;
      notifyListeners();
    }
  }

  Future<void> _save() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_kNameKey, _displayName);
      await prefs.setBool(_kDarkKey, _isDarkMode);
      await prefs.setStringList(_kCompletedKey, _completedTenseIds.toList());
      await prefs.setStringList(_kBookmarkedKey, _bookmarkedTenseIds.toList());
      await prefs.setInt(_kStreakKey, _streakDays);
      if (_lastStudyDay != null) {
        await prefs.setString(_kLastStudyKey, _lastStudyDay!);
      }
      await prefs.setInt(_kAnsweredKey, _totalAnswered);
      await prefs.setInt(_kCorrectKey, _totalCorrect);
      await prefs.setStringList(
        _kResultsKey,
        _quizResults.take(20).map((r) => jsonEncode(r.toJson())).toList(),
      );
    } catch (_) {
      // Offline storage fallback is in-memory if preferences are unavailable.
    }
  }

  void _touchStreak() {
    final now = DateTime.now();
    final today = '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
    if (_lastStudyDay == today) return;

    if (_lastStudyDay != null) {
      final yesterday = now.subtract(const Duration(days: 1));
      final yesterdayStr =
          '${yesterday.year}-${yesterday.month.toString().padLeft(2, '0')}-${yesterday.day.toString().padLeft(2, '0')}';
      if (_lastStudyDay == yesterdayStr) {
        _streakDays += 1;
      } else {
        _streakDays = 1;
      }
    } else {
      _streakDays = 1;
    }
    _lastStudyDay = today;
  }

  void setTab(int index, {TenseCategory? lessonFilter}) {
    _currentTabIndex = index;
    if (lessonFilter != null) {
      _pendingLessonFilter = lessonFilter;
    }
    notifyListeners();
  }

  TenseCategory? consumePendingLessonFilter() {
    final filter = _pendingLessonFilter;
    _pendingLessonFilter = null;
    return filter;
  }

  void setDisplayName(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty || trimmed == _displayName) return;
    _displayName = trimmed;
    notifyListeners();
    _save();
  }

  void toggleDarkMode(bool value) {
    if (_isDarkMode == value) return;
    _isDarkMode = value;
    notifyListeners();
    _save();
  }

  bool isCompleted(String tenseId) => _completedTenseIds.contains(tenseId);

  bool isBookmarked(String tenseId) => _bookmarkedTenseIds.contains(tenseId);

  void toggleCompleted(String tenseId) {
    if (_completedTenseIds.contains(tenseId)) {
      _completedTenseIds.remove(tenseId);
    } else {
      _completedTenseIds.add(tenseId);
      _touchStreak();
    }
    notifyListeners();
    _save();
  }

  void toggleBookmark(String tenseId) {
    if (_bookmarkedTenseIds.contains(tenseId)) {
      _bookmarkedTenseIds.remove(tenseId);
    } else {
      _bookmarkedTenseIds.add(tenseId);
    }
    notifyListeners();
    _save();
  }

  void recordQuizResult({
    required String title,
    required int score,
    required int total,
  }) {
    _touchStreak();
    _totalAnswered += total;
    _totalCorrect += score;
    _quizResults.insert(
      0,
      QuizResult(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        title: title,
        score: score,
        total: total,
        timestampIso: DateTime.now().toIso8601String(),
      ),
    );
    if (_quizResults.length > 20) {
      _quizResults.removeLast();
    }
    notifyListeners();
    _save();
  }

  Future<void> resetProgress() async {
    _completedTenseIds.clear();
    _bookmarkedTenseIds.clear();
    _quizResults.clear();
    _totalAnswered = 0;
    _totalCorrect = 0;
    _streakDays = 1;
    _lastStudyDay = null;
    notifyListeners();
    await _save();
  }
}
