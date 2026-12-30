import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/database/app_database.dart';
import '../../core/localization/app_strings.dart';
import '../../core/providers/app_providers.dart';
import '../../core/theme/app_tokens.dart';
import '../../shared/widgets/manuscript_components.dart';
import '../catalog/mezmur_details_screen.dart';

class CategoriesScreen extends ConsumerStatefulWidget {
  const CategoriesScreen({super.key});

  @override
  ConsumerState<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends ConsumerState<CategoriesScreen> {
  List<Category> _categories = [];
  final Map<String, int> _counts = {};
  String _query = '';
  bool _grid = true;
  bool _sortNativeFirst = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final repo = ref.read(mezmurRepositoryProvider);
    final cats = await repo.getCategories();
    final counts = <String, int>{};
    for (final category in cats) {
      counts[category.id] = (await repo.getMezmursByCategory(
        category.id,
      )).length;
    }
    if (mounted) {
      setState(() {
        _categories = cats;
        _counts.addAll(counts);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings(ref.watch(settingsProvider).languageCode);

    return Scaffold(
      appBar: AppBar(
        title: Text(strings.navCategories),
        actions: [
          IconButton(
            tooltip: _grid ? 'List view' : 'Grid view',
            icon: Icon(
              _grid ? Icons.view_list_rounded : Icons.grid_view_rounded,
            ),
            onPressed: () => setState(() => _grid = !_grid),
          ),
          IconButton(
            tooltip: 'Sort categories',
            icon: const Icon(Icons.sort_by_alpha_rounded),
            onPressed: () =>
                setState(() => _sortNativeFirst = !_sortNativeFirst),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
            child: TextField(
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Find a category',
              ),
              onChanged: (value) =>
                  setState(() => _query = value.trim().toLowerCase()),
            ),
          ),
          Expanded(
            child: Builder(
              builder: (context) {
                final categories = _categories
                    .where(
                      (c) =>
                          c.nativeName.toLowerCase().contains(_query) ||
                          c.name.toLowerCase().contains(_query),
                    )
                    .toList();
                categories.sort(
                  (a, b) => _sortNativeFirst
                      ? a.nativeName.compareTo(b.nativeName)
                      : a.name.compareTo(b.name),
                );
                if (categories.isEmpty) {
                  return ManuscriptEmptyState(
                    icon: Icons.category_outlined,
                    title: 'No categories found',
                    message: _categories.isEmpty
                        ? 'Synchronize the library to see published categories here.'
                        : 'Try another category name.',
                  );
                }
                if (_grid) {
                  return GridView.builder(
                    padding: const EdgeInsets.all(16),
                    gridDelegate:
                        const SliverGridDelegateWithMaxCrossAxisExtent(
                          maxCrossAxisExtent: 220,
                          mainAxisSpacing: 12,
                          crossAxisSpacing: 12,
                          childAspectRatio: 1.12,
                        ),
                    itemCount: categories.length,
                    itemBuilder: (context, index) => _CategoryTile(
                      category: categories[index],
                      count: _counts[categories[index].id] ?? 0,
                      onTap: () => _openCategory(categories[index]),
                    ),
                  );
                }
                return ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: categories.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final category = categories[index];
                    return Card(
                      child: ListTile(
                        leading: const Icon(
                          Icons.menu_book_rounded,
                          color: AppTokens.primaryIndigo,
                        ),
                        title: Text(category.nativeName),
                        subtitle: Text(
                          '${category.name} · ${_counts[category.id] ?? 0} mezmur',
                        ),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () => _openCategory(category),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _openCategory(Category category) => Navigator.of(context).push(
    MaterialPageRoute(
      builder: (_) => CategoryMezmursScreen(category: category),
    ),
  );
}

class _CategoryTile extends StatelessWidget {
  final Category category;
  final int count;
  final VoidCallback onTap;
  const _CategoryTile({
    required this.category,
    required this.count,
    required this.onTap,
  });
  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(16),
    child: ManuscriptFrame(
      emphasized: true,
      padding: const EdgeInsets.all(13),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: AppTokens.primaryIndigo.withValues(alpha: .1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.menu_book_rounded,
              color: AppTokens.primaryIndigo,
            ),
          ),
          Text(
            category.nativeName,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          Text('$count mezmur', style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    ),
  );
}

class CategoryMezmursScreen extends ConsumerStatefulWidget {
  final Category category;

  const CategoryMezmursScreen({super.key, required this.category});

  @override
  ConsumerState<CategoryMezmursScreen> createState() =>
      _CategoryMezmursScreenState();
}

class _CategoryMezmursScreenState extends ConsumerState<CategoryMezmursScreen> {
  List<Mezmur> _all = [];
  List<Language> _languages = [];
  String? _selectedLang;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final repo = ref.read(mezmurRepositoryProvider);
    final langs = await repo.getLanguages();
    final items = await repo.getMezmursByCategory(
      widget.category.id,
      languageCode: _selectedLang,
    );
    if (!mounted) return;
    setState(() {
      _languages = langs;
      _all = items;
    });
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _query.trim().isEmpty
        ? _all
        : _all
              .where(
                (m) =>
                    m.primaryTitle.toLowerCase().contains(_query.toLowerCase()),
              )
              .toList();

    return Scaffold(
      appBar: AppBar(title: Text(widget.category.nativeName)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppTokens.spaceMd,
              vertical: AppTokens.spaceSm,
            ),
            child: TextField(
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Search in category...',
                border: OutlineInputBorder(),
              ),
              onChanged: (v) => setState(() => _query = v),
            ),
          ),
          if (_languages.isNotEmpty)
            SizedBox(
              height: 44,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(
                  horizontal: AppTokens.spaceMd,
                ),
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: const Text('All'),
                      selected: _selectedLang == null,
                      onSelected: (_) {
                        setState(() => _selectedLang = null);
                        _load();
                      },
                    ),
                  ),
                  ..._languages.map(
                    (l) => Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: FilterChip(
                        label: Text(l.nativeName),
                        selected: _selectedLang == l.code,
                        onSelected: (_) {
                          setState(() => _selectedLang = l.code);
                          _load();
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          Expanded(
            child: filtered.isEmpty
                ? const Center(child: Text('No Mezmurs in this category.'))
                : ListView.builder(
                    padding: const EdgeInsets.all(AppTokens.spaceMd),
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final m = filtered[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: ListTile(
                          title: Text(m.primaryTitle),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) =>
                                    MezmurDetailsScreen(mezmurId: m.id),
                              ),
                            );
                          },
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
