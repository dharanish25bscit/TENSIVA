import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/questions_data.dart';
import '../../providers/app_state_provider.dart';
import '../../theme/app_theme.dart';
import 'quiz_session_screen.dart';

class PracticeScreen extends StatelessWidget {
  const PracticeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final results = context.watch<AppStateProvider>().quizResults;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Practice & Quizzes', style: theme.textTheme.headlineMedium),
            const SizedBox(height: 4),
            Text(
              'Choose an everyday situation to practice choosing the right tense.',
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 18),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: AppColors.heroGradient,
                borderRadius: BorderRadius.circular(22),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Daily Mixed Challenge',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '10 randomized questions across Present, Past, and Future situations with instant feedback.',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.9),
                      fontSize: 13.5,
                    ),
                  ),
                  const SizedBox(height: 14),
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => QuizSessionScreen(
                            title: 'Mixed Tense Challenge',
                            questions: getQuestionsForTopic('mixed'),
                          ),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: AppColors.primary,
                    ),
                    icon: const Icon(Icons.play_arrow_rounded),
                    label: const Text('Start 10-Question Quiz'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            Text('Practice by Topic', style: theme.textTheme.titleLarge),
            const SizedBox(height: 12),
            ...kPracticeTopics.map((topic) {
              final count = getQuestionsForTopic(topic.id).length;
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Card(
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => QuizSessionScreen(
                            title: topic.title,
                            questions: getQuestionsForTopic(topic.id),
                          ),
                        ),
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              color: topic.color.withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Icon(topic.icon, color: topic.color),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(topic.title, style: theme.textTheme.titleMedium),
                                const SizedBox(height: 2),
                                Text(topic.subtitle, style: theme.textTheme.bodyMedium),
                                const SizedBox(height: 4),
                                Text(
                                  '$count scenario questions',
                                  style: TextStyle(
                                    color: topic.color,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Icon(
                            Icons.chevron_right_rounded,
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }),
            if (results.isNotEmpty) ...[
              const SizedBox(height: 14),
              Text('Recent Attempts', style: theme.textTheme.titleLarge),
              const SizedBox(height: 10),
              ...results.take(4).map(
                    (res) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Card(
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: (res.accuracy >= 0.7 ? AppColors.success : AppColors.warning)
                                .withValues(alpha: 0.14),
                            child: Text(
                              '${(res.accuracy * 100).round()}%',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                                color: res.accuracy >= 0.7 ? AppColors.success : AppColors.warning,
                              ),
                            ),
                          ),
                          title: Text(res.title, style: theme.textTheme.titleMedium),
                          subtitle: Text('Score: ${res.score} / ${res.total}'),
                        ),
                      ),
                    ),
                  ),
            ],
          ],
        ),
      ),
    );
  }
}
