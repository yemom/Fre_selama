import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/database/app_database.dart';
import '../../core/providers/app_providers.dart';
import '../../core/theme/app_tokens.dart';
import '../reader/mezmur_reader_screen.dart';

class HistoryScreen extends ConsumerStatefulWidget {
  const HistoryScreen({super.key});

  @override
  ConsumerState<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends ConsumerState<HistoryScreen> {
  List<Mezmur> _items = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final list = await ref
        .read(mezmurRepositoryProvider)
        .getRecentlyRead(limit: 50);
    if (mounted) setState(() => _items = list);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Reading History'),
        actions: [
          if (_items.isNotEmpty)
            IconButton(
              tooltip: 'Clear History',
              icon: const Icon(Icons.delete_sweep_outlined),
              onPressed: () async {
                await ref.read(mezmurRepositoryProvider).clearReadingHistory();
                await _load();
              },
            ),
        ],
      ),
      body: _items.isEmpty
          ? const Center(child: Text('No reading history yet.'))
          : ListView.builder(
              padding: const EdgeInsets.all(AppTokens.spaceMd),
              itemCount: _items.length,
              itemBuilder: (context, index) {
                final m = _items[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: const Icon(Icons.history),
                    title: Text(m.primaryTitle),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      Navigator.of(context)
                          .push(
                            MaterialPageRoute(
                              builder: (_) => MezmurReaderScreen(
                                mezmurId: m.id,
                                queueIds: _items.map((e) => e.id).toList(),
                                initialIndex: index,
                              ),
                            ),
                          )
                          .then((_) => _load());
                    },
                  ),
                );
              },
            ),
    );
  }
}
