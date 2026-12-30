import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/database/app_database.dart';
import '../../core/localization/app_strings.dart';
import '../../core/providers/app_providers.dart';
import '../../core/theme/app_tokens.dart';
import '../catalog/mezmur_details_screen.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final _controller = TextEditingController();
  List<Mezmur> _results = [];
  List<Language> _languages = [];
  String? _selectedLang;
  bool _searching = false;
  List<String> _recentQueries = [];

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    final repo = ref.read(mezmurRepositoryProvider);
    final langs = await repo.getLanguages();
    final initial = await repo.searchOffline(query: '');
    final saved = await repo.getSetting('recent_searches');
    if (!mounted) return;
    setState(() {
      _languages = langs;
      _results = initial;
      _recentQueries = (saved ?? '')
          .split('\u001f')
          .where((q) => q.isNotEmpty)
          .take(6)
          .toList();
    });
  }

  Future<void> _runSearch(String query) async {
    setState(() => _searching = true);
    final results = await ref
        .read(mezmurRepositoryProvider)
        .searchOffline(query: query, languageCode: _selectedLang);
    if (!mounted) return;
    setState(() {
      _results = results;
      _searching = false;
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings(ref.watch(settingsProvider).languageCode);

    return Scaffold(
      appBar: AppBar(title: Text(strings.navSearch)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(AppTokens.spaceMd),
            child: TextField(
              controller: _controller,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _controller.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _controller.clear();
                          _runSearch('');
                        },
                      )
                    : null,
                hintText: strings.searchHint,
                border: const OutlineInputBorder(),
              ),
              onChanged: _runSearch,
              onSubmitted: _saveSearch,
            ),
          ),
          if (_languages.isNotEmpty)
            SizedBox(
              height: 42,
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
                        _runSearch(_controller.text);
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
                          _runSearch(_controller.text);
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          if (_controller.text.trim().isEmpty && _recentQueries.isNotEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppTokens.spaceMd,
                4,
                AppTokens.spaceMd,
                2,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Recent searches',
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                      TextButton(
                        onPressed: () async {
                          setState(() => _recentQueries = []);
                          await ref
                              .read(mezmurRepositoryProvider)
                              .setSetting('recent_searches', '');
                        },
                        child: const Text('Clear'),
                      ),
                    ],
                  ),
                  Wrap(
                    spacing: 7,
                    children: _recentQueries
                        .map(
                          (query) => InputChip(
                            label: Text(query),
                            onPressed: () {
                              _controller.text = query;
                              _runSearch(query);
                              setState(() {});
                            },
                            onDeleted: () async {
                              setState(() => _recentQueries.remove(query));
                              await ref
                                  .read(mezmurRepositoryProvider)
                                  .setSetting(
                                    'recent_searches',
                                    _recentQueries.join('\u001f'),
                                  );
                            },
                          ),
                        )
                        .toList(),
                  ),
                ],
              ),
            ),
          Expanded(
            child: _searching
                ? const Center(child: CircularProgressIndicator())
                : _results.isEmpty
                ? const Center(
                    child: Text('No matching Mezmurs found offline.'),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(AppTokens.spaceMd),
                    itemCount: _results.length,
                    itemBuilder: (context, index) {
                      final m = _results[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: ListTile(
                          title: _highlightTitle(
                            m.primaryTitle,
                            _controller.text,
                          ),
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

  Future<void> _saveSearch(String value) async {
    final query = value.trim();
    if (query.isEmpty) return;
    setState(() {
      _recentQueries.remove(query);
      _recentQueries.insert(0, query);
      if (_recentQueries.length > 6) {
        _recentQueries = _recentQueries.take(6).toList();
      }
    });
    await ref
        .read(mezmurRepositoryProvider)
        .setSetting('recent_searches', _recentQueries.join('\u001f'));
  }

  Widget _highlightTitle(String title, String query) {
    final start = title.toLowerCase().indexOf(query.trim().toLowerCase());
    if (query.trim().isEmpty || start < 0) return Text(title);
    final end = start + query.trim().length;
    final safeEnd = end > title.length ? title.length : end;
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(text: title.substring(0, start)),
          TextSpan(
            text: title.substring(start, safeEnd),
            style: const TextStyle(
              color: AppTokens.primaryVermilion,
              fontWeight: FontWeight.w700,
            ),
          ),
          TextSpan(text: title.substring(safeEnd)),
        ],
      ),
    );
  }
}
