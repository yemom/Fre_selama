import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/admin_auth_provider.dart';

class AdminContributionsScreen extends ConsumerStatefulWidget {
  const AdminContributionsScreen({super.key});

  @override
  ConsumerState<AdminContributionsScreen> createState() =>
      _AdminContributionsScreenState();
}

class _AdminContributionsScreenState
    extends ConsumerState<AdminContributionsScreen> {
  List<Map<String, dynamic>> _items = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    final res = await ref.read(adminApiClientProvider).listContributions();
    if (mounted) {
      setState(() {
        _items = (res['items'] as List<dynamic>).cast<Map<String, dynamic>>();
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contributions')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _items.isEmpty
              ? const Center(child: Text('No community contributions yet.'))
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: _items.length,
                  itemBuilder: (context, index) {
                    final c = _items[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 10),
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${c['title']} (${(c['languageCode'] as String).toUpperCase()})',
                              style:
                                  const TextStyle(fontWeight: FontWeight.w700),
                            ),
                            const SizedBox(height: 6),
                            Text(c['lyricText'] as String),
                            const SizedBox(height: 8),
                            Text('Status: ${c['status']}',
                                style: Theme.of(context).textTheme.bodySmall),
                            if (c['status'] == 'PENDING')
                              Row(
                                children: [
                                  TextButton(
                                    onPressed: () async {
                                      await ref
                                          .read(adminApiClientProvider)
                                          .reviewContribution(c['id'] as String,
                                              'APPROVED', 'Approved');
                                      await _load();
                                    },
                                    child: const Text('Approve'),
                                  ),
                                  TextButton(
                                    onPressed: () async {
                                      await ref
                                          .read(adminApiClientProvider)
                                          .reviewContribution(c['id'] as String,
                                              'REJECTED', 'Rejected');
                                      await _load();
                                    },
                                    child: const Text('Reject'),
                                  ),
                                ],
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}

// AdminUsersScreen moved to admin_users_screen.dart with search, filters, create, status & audit history.

class AdminAuditLogsScreen extends ConsumerStatefulWidget {
  const AdminAuditLogsScreen({super.key});

  @override
  ConsumerState<AdminAuditLogsScreen> createState() =>
      _AdminAuditLogsScreenState();
}

class _AdminAuditLogsScreenState extends ConsumerState<AdminAuditLogsScreen> {
  List<Map<String, dynamic>> _logs = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    final res = await ref.read(adminApiClientProvider).listAuditLogs();
    if (mounted) {
      setState(() {
        _logs = (res['items'] as List<dynamic>).cast<Map<String, dynamic>>();
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Audit Logs')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _logs.length,
              itemBuilder: (context, index) {
                final l = _logs[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    title: Text(
                      l['action'] as String,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(
                      '${l['actorEmail'] ?? 'system'} · ${l['entityType']}\n${l['createdAt']}',
                    ),
                    isThreeLine: true,
                  ),
                );
              },
            ),
    );
  }
}
