import 'package:flutter/material.dart';

import '../../data/tenses_data.dart';
import '../../models/tense_models.dart';
import '../../widgets/common_widgets.dart';
import '../lessons/tense_detail_screen.dart';

class ReferenceScreen extends StatefulWidget {
  const ReferenceScreen({super.key});

  @override
  State<ReferenceScreen> createState() => _ReferenceScreenState();
}

class _ReferenceScreenState extends State<ReferenceScreen> {
  final TextEditingController _searchController = TextEditingController();
  TenseCategory? _category;
  bool _compactMode = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final query = _searchController.text.trim().toLowerCase();

    final items = kTenses.where((tense) {
      if (_category != null && tense.category != _category) return false;
      if (query.isEmpty) return true;
      return tense.name.toLowerCase().contains(query) ||
          tense.formulaPositive.toLowerCase().contains(query) ||
          tense.signalWords.any((w) => w.toLowerCase().contains(query));
    }).toList();

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Quick Reference', style: theme.textTheme.headlineMedium),
                          const SizedBox(height: 2),
                          Text(
                            'Concise formulas & signal words at a glance.',
                            style: theme.textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                    IconButton.filledTonal(
                      tooltip: _compactMode ? 'Card view' : 'Compact table view',
                      onPressed: () => setState(() => _compactMode = !_compactMode),
                      icon: Icon(_compactMode ? Icons.view_agenda_rounded : Icons.table_rows_rounded),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _searchController,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    hintText: 'Find formula or signal word...',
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
                const SizedBox(height: 10),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      FilterChip(
                        label: const Text('All'),
                        selected: _category == null,
                        onSelected: (_) => setState(() => _category = null),
                      ),
                      const SizedBox(width: 8),
                      ...TenseCategory.values.map(
                        (cat) => Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: FilterChip(
                            label: Text(cat.label),
                            selected: _category == cat,
                            onSelected: (_) => setState(() => _category = cat),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: _compactMode
                ? SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                    scrollDirection: Axis.vertical,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: DataTable(
                        headingRowHeight: 44,
                        dataRowMinHeight: 54,
                        dataRowMaxHeight: 72,
                        columns: const [
                          DataColumn(label: Text('Tense')),
                          DataColumn(label: Text('Positive Formula')),
                          DataColumn(label: Text('Signal Words')),
                        ],
                        rows: items
                            .map(
                              (t) => DataRow(
                                onSelectChanged: (_) {
                                  Navigator.of(context).push(
                                    MaterialPageRoute<void>(
                                      builder: (_) => TenseDetailScreen(tense: t),
                                    ),
                                  );
                                },
                                cells: [
                                  DataCell(
                                    Text(
                                      t.shortName,
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                        color: t.category.color,
                                      ),
                                    ),
                                  ),
                                  DataCell(SizedBox(width: 220, child: Text(t.formulaPositive))),
                                  DataCell(
                                    SizedBox(
                                      width: 170,
                                      child: Text(t.signalWords.take(4).join(', ')),
                                    ),
                                  ),
                                ],
                              ),
                            )
                            .toList(),
                      ),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                    itemCount: items.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final tense = items[index];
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
                            padding: const EdgeInsets.all(15),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        tense.name,
                                        style: theme.textTheme.titleMedium?.copyWith(fontSize: 15.5),
                                      ),
                                    ),
                                    TenseBadge(
                                      label: tense.category.label,
                                      color: tense.category.color,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  tense.formulaPositive,
                                  style: TextStyle(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w700,
                                    color: tense.category.color,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '"${tense.quickExample}"',
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Clues: ${tense.signalWords.take(4).join(' • ')}',
                                  style: theme.textTheme.bodyMedium?.copyWith(fontSize: 12),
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
