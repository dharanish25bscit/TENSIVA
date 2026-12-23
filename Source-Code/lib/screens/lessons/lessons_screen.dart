import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/tenses_data.dart';
import '../../models/tense_models.dart';
import '../../providers/app_state_provider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common_widgets.dart';
import 'tense_detail_screen.dart';

class LessonsScreen extends StatefulWidget {
  const LessonsScreen({super.key});

  @override
  State<LessonsScreen> createState() => _LessonsScreenState();
}

class _LessonsScreenState extends State<LessonsScreen> {
  final TextEditingController _searchController = TextEditingController();
  TenseCategory? _selectedCategory;
  bool _savedOnly = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppStateProvider>();
    final pendingFilter = state.consumePendingLessonFilter();
    if (pendingFilter != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        setState(() {
          _selectedCategory = pendingFilter;
          _savedOnly = false;
        });
      });
    }

    final query = _searchController.text.trim().toLowerCase();
    final filtered = kTenses.where((tense) {
      if (_savedOnly && !state.isBookmarked(tense.id)) return false;
      if (_selectedCategory != null && tense.category != _selectedCategory) {
        return false;
      }
      if (query.isEmpty) return true;
      return tense.name.toLowerCase().contains(query) ||
          tense.tagline.toLowerCase().contains(query) ||
          tense.signalWords.any((w) => w.toLowerCase().contains(query));
    }).toList();

    final theme = Theme.of(context);

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Tense Lessons', style: theme.textTheme.headlineMedium),
                const SizedBox(height: 4),
                Text(
                  'Clear explanations and everyday examples for all 12 tenses.',
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: _searchController,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    hintText: 'Search tense or signal word (e.g. yesterday)',
                    prefixIcon: const Icon(Icons.search_rounded),
                    suffixIcon: query.isEmpty
                        ? null
                        : IconButton(
                            onPressed: () {
                              _searchController.clear();
                              setState(() {});
                            },
                            icon: const Icon(Icons.close_rounded),
                          ),
                  ),
                ),
                const SizedBox(height: 12),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      FilterChip(
                        label: const Text('All (12)'),
                        selected: _selectedCategory == null && !_savedOnly,
                        onSelected: (_) => setState(() {
                          _selectedCategory = null;
                          _savedOnly = false;
                        }),
                      ),
                      const SizedBox(width: 8),
                      ...TenseCategory.values.map(
                        (cat) => Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: FilterChip(
                            label: Text(cat.label),
                            selected: !_savedOnly && _selectedCategory == cat,
                            onSelected: (_) => setState(() {
                              _savedOnly = false;
                              _selectedCategory = cat;
                            }),
                          ),
                        ),
                      ),
                      FilterChip(
                        avatar: const Icon(Icons.bookmark_rounded, size: 16),
                        label: const Text('Saved'),
                        selected: _savedOnly,
                        onSelected: (selected) => setState(() {
                          _savedOnly = selected;
                          if (selected) _selectedCategory = null;
                        }),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: filtered.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Text(
                        _savedOnly
                            ? 'No bookmarked tenses yet. Tap the bookmark icon inside any lesson to save it here.'
                            : 'No tenses match your search.',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodyLarge,
                      ),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                    itemCount: filtered.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final tense = filtered[index];
                      final completed = state.isCompleted(tense.id);
                      final bookmarked = state.isBookmarked(tense.id);

                      return Card(
                        clipBehavior: Clip.antiAlias,
                        child: InkWell(
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) => TenseDetailScreen(tense: tense),
                              ),
                            );
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    TenseBadge(
                                      label: tense.category.label,
                                      color: tense.category.color,
                                    ),
                                    const SizedBox(width: 8),
                                    if (completed)
                                      const TenseBadge(
                                        label: 'Learned',
                                        color: AppColors.success,
                                        icon: Icons.check_rounded,
                                      ),
                                    const Spacer(),
                                    if (bookmarked)
                                      const Icon(
                                        Icons.bookmark_rounded,
                                        size: 20,
                                        color: AppColors.warning,
                                      ),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                Text(tense.name, style: theme.textTheme.titleLarge?.copyWith(fontSize: 17)),
                                const SizedBox(height: 4),
                                Text(tense.tagline, style: theme.textTheme.bodyMedium),
                                const SizedBox(height: 10),
                                Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
                                  decoration: BoxDecoration(
                                    color: tense.category.color.withValues(alpha: 0.08),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Text(
                                    '"${tense.quickExample}"',
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontStyle: FontStyle.italic,
                                      color: theme.colorScheme.onSurface,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
