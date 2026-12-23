import 'package:flutter/material.dart';

enum TenseCategory {
  present('Present', 'What happens now or regularly', Color(0xFF6C4FE0), Icons.wb_sunny_rounded),
  past('Past', 'What already happened', Color(0xFF3D8BFF), Icons.history_rounded),
  future('Future', 'What will happen next', Color(0xFF0E9F84), Icons.rocket_launch_rounded);

  const TenseCategory(this.label, this.description, this.color, this.icon);

  final String label;
  final String description;
  final Color color;
  final IconData icon;
}

class TenseExample {
  const TenseExample({
    required this.situation,
    required this.sentence,
    required this.highlight,
    required this.note,
  });

  final String situation;
  final String sentence;
  final String highlight;
  final String note;
}

class TenseItem {
  const TenseItem({
    required this.id,
    required this.name,
    required this.shortName,
    required this.category,
    required this.aspect,
    required this.tagline,
    required this.simpleExplanation,
    required this.formulaPositive,
    required this.formulaNegative,
    required this.formulaQuestion,
    required this.whenToUse,
    required this.signalWords,
    required this.commonMistake,
    required this.correction,
    required this.mistakeReason,
    required this.quickExample,
    required this.examples,
  });

  final String id;
  final String name;
  final String shortName;
  final TenseCategory category;
  final String aspect;
  final String tagline;
  final String simpleExplanation;
  final String formulaPositive;
  final String formulaNegative;
  final String formulaQuestion;
  final List<String> whenToUse;
  final List<String> signalWords;
  final String commonMistake;
  final String correction;
  final String mistakeReason;
  final String quickExample;
  final List<TenseExample> examples;
}

class PracticeTopic {
  const PracticeTopic({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
  });

  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
}

class PracticeQuestion {
  const PracticeQuestion({
    required this.id,
    required this.tenseId,
    required this.topicId,
    required this.situation,
    required this.prompt,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String id;
  final String tenseId;
  final String topicId;
  final String situation;
  final String prompt;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}

class QuizResult {
  const QuizResult({
    required this.id,
    required this.title,
    required this.score,
    required this.total,
    required this.timestampIso,
  });

  final String id;
  final String title;
  final int score;
  final int total;
  final String timestampIso;

  double get accuracy => total == 0 ? 0 : score / total;

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'score': score,
        'total': total,
        'timestampIso': timestampIso,
      };

  factory QuizResult.fromJson(Map<String, dynamic> json) => QuizResult(
        id: json['id'] as String? ?? '',
        title: json['title'] as String? ?? 'Quiz',
        score: json['score'] as int? ?? 0,
        total: json['total'] as int? ?? 1,
        timestampIso: json['timestampIso'] as String? ?? DateTime.now().toIso8601String(),
      );
}
