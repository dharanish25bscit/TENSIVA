import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/questions_data.dart';
import '../../models/tense_models.dart';
import '../../providers/app_state_provider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common_widgets.dart';
import '../lessons/tense_detail_screen.dart';
import '../practice/quiz_session_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppStateProvider>();
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final nextTense = state.nextRecommendedTense;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _Header(name: state.displayName, isDark: isDark),
            const SizedBox(height: 20),
            _HeroCard(
              completed: state.completedCount,
              total: state.totalTensesCount,
              nextTense: nextTense,
              isDark: isDark,
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Expanded(
                  child: StatMiniCard(
                    icon: Icons.check_circle_outline_rounded,
                    label: 'Learned',
                    value: '${state.completedCount}/${state.totalTensesCount}',
                    color: AppColors.success,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: StatMiniCard(
                    icon: Icons.local_fire_department_rounded,
                    label: 'Streak',
                    value: '${state.streakDays}d',
                    color: AppColors.warning,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: StatMiniCard(
                    icon: Icons.track_changes_rounded,
                    label: 'Accuracy',
                    value: state.totalAnswered == 0
                        ? '--'
                        : '${(state.overallAccuracy * 100).round()}%',
                    color: AppColors.secondary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text('Quick Actions', style: theme.textTheme.titleLarge),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _QuickActionCard(
                    icon: Icons.bolt_rounded,
                    title: 'Quick Quiz',
                    subtitle: '10 mixed questions',
                    color: AppColors.primary,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => QuizSessionScreen(
                            title: 'Quick Mixed Quiz',
                            questions: getQuestionsForTopic('mixed'),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _QuickActionCard(
                    icon: Icons.grid_view_rounded,
                    title: 'Cheat Sheet',
                    subtitle: 'All 12 formulas',
                    color: AppColors.accent,
                    onTap: () => state.setTab(3),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text('Tense Groups', style: theme.textTheme.titleLarge),
            const SizedBox(height: 12),
            ...TenseCategory.values.map(
              (category) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _TenseGroupCard(
                  category: category,
                  completed: state.completedInCategory(category),
                  total: 4,
                  onTap: () => state.setTab(1, lessonFilter: category),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.name, required this.isDark});

  final String name;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Hello, $name', style: theme.textTheme.bodyLarge),
              const SizedBox(height: 2),
              Text('Tensiva', style: theme.textTheme.headlineMedium),
            ],
          ),
        ),
        IconButton.filledTonal(
          tooltip: isDark ? 'Switch to light theme' : 'Switch to dark theme',
          onPressed: () => context.read<AppStateProvider>().toggleDarkMode(!isDark),
          icon: Icon(isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded),
        ),
      ],
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({
    required this.completed,
    required this.total,
    required this.nextTense,
    required this.isDark,
  });

  final int completed;
  final int total;
  final TenseItem nextTense;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final progress = total == 0 ? 0.0 : completed / total;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: isDark ? AppColors.darkHeroGradient : AppColors.heroGradient,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: isDark ? 0.2 : 0.28),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(99),
            ),
            child: Text(
              completed == total ? 'All 12 tenses completed!' : 'Up next: ${nextTense.name}',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 14),
          const Text(
            'Master Tenses for\nEveryday English',
            style: TextStyle(
              color: Colors.white,
              fontSize: 25,
              fontWeight: FontWeight.w800,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Simple explanations, real-life examples, topic practice, and a concise reference guide.',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.9),
              fontSize: 13.5,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(99),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 7,
              backgroundColor: Colors.white.withValues(alpha: 0.25),
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            '$completed of $total lessons completed (${(progress * 100).round()}%)',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.9),
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => TenseDetailScreen(tense: nextTense),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: AppColors.primary,
            ),
            icon: const Icon(Icons.play_arrow_rounded),
            label: Text(completed == 0 ? 'Start First Lesson' : 'Continue Learning'),
          ),
        ],
      ),
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  const _QuickActionCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color),
              ),
              const SizedBox(height: 12),
              Text(title, style: theme.textTheme.titleMedium),
              const SizedBox(height: 2),
              Text(subtitle, style: theme.textTheme.bodyMedium),
            ],
          ),
        ),
      ),
    );
  }
}

class _TenseGroupCard extends StatelessWidget {
  const _TenseGroupCard({
    required this.category,
    required this.completed,
    required this.total,
    required this.onTap,
  });

  final TenseCategory category;
  final int completed;
  final int total;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final ratio = total == 0 ? 0.0 : completed / total;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: category.color.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(category.icon, color: category.color),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(category.label, style: theme.textTheme.titleMedium),
                        const Spacer(),
                        Text(
                          '$completed/$total',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: category.color,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(category.description, style: theme.textTheme.bodyMedium),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(99),
                      child: LinearProgressIndicator(
                        value: ratio,
                        minHeight: 5,
                        backgroundColor: category.color.withValues(alpha: 0.12),
                        valueColor: AlwaysStoppedAnimation<Color>(category.color),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                Icons.chevron_right_rounded,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
