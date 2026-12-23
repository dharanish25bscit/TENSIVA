import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/questions_data.dart';
import '../../models/tense_models.dart';
import '../../providers/app_state_provider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common_widgets.dart';
import '../practice/quiz_session_screen.dart';

class TenseDetailScreen extends StatelessWidget {
  const TenseDetailScreen({super.key, required this.tense});

  final TenseItem tense;

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppStateProvider>();
    final completed = state.isCompleted(tense.id);
    final bookmarked = state.isBookmarked(tense.id);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(tense.name, style: const TextStyle(fontSize: 19)),
        actions: [
          IconButton(
            tooltip: bookmarked ? 'Remove bookmark' : 'Save for later',
            onPressed: () => state.toggleBookmark(tense.id),
            icon: Icon(
              bookmarked ? Icons.bookmark_rounded : Icons.bookmark_outline_rounded,
              color: bookmarked ? AppColors.warning : null,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: tense.category.color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      TenseBadge(
                        label: '${tense.category.label} • ${tense.aspect}',
                        color: tense.category.color,
                      ),
                      const Spacer(),
                      if (completed)
                        const TenseBadge(
                          label: 'Learned',
                          color: AppColors.success,
                          icon: Icons.check_circle_rounded,
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(tense.tagline, style: theme.textTheme.titleLarge),
                  const SizedBox(height: 8),
                  Text(tense.simpleExplanation, style: theme.textTheme.bodyLarge),
                ],
              ),
            ),
            const SizedBox(height: 22),
            Text('Sentence Structure', style: theme.textTheme.titleLarge),
            const SizedBox(height: 10),
            FormulaRowCard(
              label: 'Affirmative (+)',
              formula: tense.formulaPositive,
              color: AppColors.success,
              icon: Icons.add_circle_outline_rounded,
            ),
            const SizedBox(height: 8),
            FormulaRowCard(
              label: 'Negative (−)',
              formula: tense.formulaNegative,
              color: AppColors.error,
              icon: Icons.remove_circle_outline_rounded,
            ),
            const SizedBox(height: 8),
            FormulaRowCard(
              label: 'Question (?)',
              formula: tense.formulaQuestion,
              color: AppColors.secondary,
              icon: Icons.help_outline_rounded,
            ),
            const SizedBox(height: 22),
            Text('When to Use', style: theme.textTheme.titleLarge),
            const SizedBox(height: 10),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: tense.whenToUse
                      .map(
                        (point) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 5),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(Icons.check_rounded, size: 18, color: tense.category.color),
                              const SizedBox(width: 10),
                              Expanded(child: Text(point, style: theme.textTheme.bodyLarge)),
                            ],
                          ),
                        ),
                      )
                      .toList(),
                ),
              ),
            ),
            const SizedBox(height: 22),
            Text('Everyday Examples', style: theme.textTheme.titleLarge),
            const SizedBox(height: 10),
            ...tense.examples.map(
              (example) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TenseBadge(
                          label: example.situation,
                          color: tense.category.color,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          example.sentence,
                          style: theme.textTheme.titleMedium?.copyWith(fontSize: 15.5),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Key verb: ${example.highlight} — ${example.note}',
                          style: theme.textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 14),
            Text('Signal Words', style: theme.textTheme.titleLarge),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: tense.signalWords
                  .map(
                    (word) => Chip(
                      label: Text(word),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 22),
            Text('Common Mistake to Avoid', style: theme.textTheme.titleLarge),
            const SizedBox(height: 10),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.close_rounded, color: AppColors.error, size: 20),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            tense.commonMistake,
                            style: const TextStyle(
                              color: AppColors.error,
                              fontWeight: FontWeight.w600,
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.check_rounded, color: AppColors.success, size: 20),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            tense.correction,
                            style: const TextStyle(
                              color: AppColors.success,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(tense.mistakeReason, style: theme.textTheme.bodyMedium),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => QuizSessionScreen(
                            title: '${tense.shortName} Practice',
                            questions: getQuestionsForTense(tense.id),
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.quiz_rounded),
                    label: const Text('Practice'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      state.toggleCompleted(tense.id);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            completed
                                ? 'Marked ${tense.shortName} as unlearned.'
                                : 'Great job! ${tense.shortName} marked as learned.',
                          ),
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: completed ? AppColors.success : AppColors.primary,
                    ),
                    icon: Icon(
                      completed ? Icons.check_circle_rounded : Icons.task_alt_rounded,
                    ),
                    label: Text(completed ? 'Learned' : 'Mark Learned'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
