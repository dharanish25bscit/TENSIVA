import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/tenses_data.dart';
import '../../models/tense_models.dart';
import '../../providers/app_state_provider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common_widgets.dart';

class QuizSessionScreen extends StatefulWidget {
  const QuizSessionScreen({
    super.key,
    required this.title,
    required this.questions,
  });

  final String title;
  final List<PracticeQuestion> questions;

  @override
  State<QuizSessionScreen> createState() => _QuizSessionScreenState();
}

class _QuizSessionScreenState extends State<QuizSessionScreen> {
  int _index = 0;
  int? _selectedOption;
  int _score = 0;
  bool _finished = false;

  void _selectOption(int optionIndex) {
    if (_selectedOption != null) return;
    final question = widget.questions[_index];
    setState(() {
      _selectedOption = optionIndex;
      if (optionIndex == question.correctIndex) {
        _score += 1;
      }
    });
  }

  void _next() {
    if (_index + 1 >= widget.questions.length) {
      context.read<AppStateProvider>().recordQuizResult(
            title: widget.title,
            score: _score,
            total: widget.questions.length,
          );
      setState(() => _finished = true);
      return;
    }
    setState(() {
      _index += 1;
      _selectedOption = null;
    });
  }

  void _restart() {
    setState(() {
      _index = 0;
      _selectedOption = null;
      _score = 0;
      _finished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (_finished) {
      final total = widget.questions.length;
      final pct = total == 0 ? 0 : (_score / total * 100).round();
      final passed = pct >= 70;
      return Scaffold(
        appBar: AppBar(title: Text(widget.title)),
        body: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 76,
                      height: 76,
                      decoration: BoxDecoration(
                        color: (passed ? AppColors.success : AppColors.warning).withValues(alpha: 0.14),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        passed ? Icons.emoji_events_rounded : Icons.refresh_rounded,
                        size: 40,
                        color: passed ? AppColors.success : AppColors.warning,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      passed ? 'Well done!' : 'Keep practicing!',
                      style: theme.textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'You scored $_score out of $total ($pct%)',
                      style: theme.textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 22),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: _restart,
                        icon: const Icon(Icons.replay_rounded),
                        label: const Text('Try Again'),
                      ),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text('Back to Practice'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }

    final question = widget.questions[_index];
    final tense = getTenseById(question.tenseId);
    final answered = _selectedOption != null;
    final isCorrect = _selectedOption == question.correctIndex;
    final progress = (_index + (answered ? 1 : 0)) / widget.questions.length;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title, style: const TextStyle(fontSize: 18)),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Text(
                '${_index + 1}/${widget.questions.length}',
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          LinearProgressIndicator(
            value: progress,
            minHeight: 5,
            backgroundColor: AppColors.primary.withValues(alpha: 0.12),
            valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      TenseBadge(
                        label: question.situation,
                        color: tense.category.color,
                      ),
                      const SizedBox(width: 8),
                      if (answered)
                        TenseBadge(
                          label: tense.shortName,
                          color: AppColors.primary,
                        ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Text(
                        question.prompt,
                        style: theme.textTheme.titleLarge?.copyWith(height: 1.4),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  ...List.generate(question.options.length, (idx) {
                    final optionText = question.options[idx];
                    Color borderColor = theme.dividerColor.withValues(alpha: 0.4);
                    Color? bgColor;
                    IconData? trailingIcon;
                    Color? iconColor;

                    if (answered) {
                      if (idx == question.correctIndex) {
                        borderColor = AppColors.success;
                        bgColor = AppColors.success.withValues(alpha: 0.12);
                        trailingIcon = Icons.check_circle_rounded;
                        iconColor = AppColors.success;
                      } else if (idx == _selectedOption) {
                        borderColor = AppColors.error;
                        bgColor = AppColors.error.withValues(alpha: 0.12);
                        trailingIcon = Icons.cancel_rounded;
                        iconColor = AppColors.error;
                      }
                    }

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Material(
                        color: bgColor ?? theme.cardTheme.color,
                        borderRadius: BorderRadius.circular(16),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(16),
                          onTap: () => _selectOption(idx),
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: borderColor,
                                width: answered && (idx == question.correctIndex || idx == _selectedOption) ? 1.8 : 1,
                              ),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    optionText,
                                    style: theme.textTheme.titleMedium?.copyWith(fontSize: 15.5),
                                  ),
                                ),
                                if (trailingIcon != null)
                                  Icon(trailingIcon, color: iconColor),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                  if (answered) ...[
                    const SizedBox(height: 12),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: (isCorrect ? AppColors.success : AppColors.error).withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: (isCorrect ? AppColors.success : AppColors.error).withValues(alpha: 0.35),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            isCorrect ? 'Correct!' : 'Not quite',
                            style: TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 15,
                              color: isCorrect ? AppColors.success : AppColors.error,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(question.explanation, style: theme.textTheme.bodyLarge),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _next,
                        child: Text(
                          _index + 1 >= widget.questions.length ? 'View Score' : 'Next Question',
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
