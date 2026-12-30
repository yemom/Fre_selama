import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_tokens.dart';
import '../providers/admin_auth_provider.dart';
import 'admin_mezmur_editor_screen.dart';

class AdminMezmurListScreen extends ConsumerStatefulWidget {
  final String? initialFilter;
  final String titleOverride;

  const AdminMezmurListScreen({
    super.key,
    this.initialFilter,
    this.titleOverride = 'Manage Mezmur',
  });

  @override
  ConsumerState<AdminMezmurListScreen> createState() =>
      _AdminMezmurListScreenState();
}

class _AdminMezmurListScreenState extends ConsumerState<AdminMezmurListScreen> {
  String? _statusFilter;
  List<Map<String, dynamic>> _items = [];
  bool _loading = true;
  String? _error;

  static const _statuses = [
    null,
    'DRAFT',
    'SUBMITTED_FOR_REVIEW',
    'UNDER_REVIEW',
    'APPROVED',
    'PUBLISHED',
    'CHANGES_REQUESTED',
  ];

  @override
  void initState() {
    super.initState();
    _statusFilter = widget.initialFilter;
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final page = await ref
          .read(adminApiClientProvider)
          .listMezmurs(status: _statusFilter, size: 50);
      if (mounted) {
        setState(() {
          _items =
              (page['items'] as List<dynamic>).cast<Map<String, dynamic>>();
          _loading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = e.toString();
          _loading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(adminAuthProvider).user;

    return Scaffold(
      appBar: AppBar(title: Text(widget.titleOverride)),
      floatingActionButton: user?.canEdit == true
          ? FloatingActionButton.extended(
              backgroundColor: AppTokens.brandBurgundy,
              foregroundColor: AppTokens.brandIvory,
              onPressed: () => Navigator.of(context)
                  .push(
                    MaterialPageRoute(
                      builder: (_) => const AdminMezmurEditorScreen(),
                    ),
                  )
                  .then((_) => _load()),
              icon: const Icon(Icons.add),
              label: const Text('Add Mezmur'),
            )
          : null,
      body: Column(
        children: [
          SizedBox(
            height: 48,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              children: _statuses.map((s) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(s?.replaceAll('_', ' ') ?? 'ALL'),
                    selected: _statusFilter == s,
                    onSelected: (_) {
                      setState(() => _statusFilter = s);
                      _load();
                    },
                  ),
                );
              }).toList(),
            ),
          ),
          if (_error != null)
            Padding(
              padding: const EdgeInsets.all(12),
              child: Text(_error!,
                  style: const TextStyle(color: AppTokens.brandDarkRed)),
            ),
          Expanded(
            child: _loading
                ? const Center(child: CircularProgressIndicator())
                : RefreshIndicator(
                    onRefresh: _load,
                    child: ListView.builder(
                      padding: const EdgeInsets.fromLTRB(14, 6, 14, 88),
                      itemCount: _items.length,
                      itemBuilder: (context, index) {
                        final m = _items[index];
                        final status = m['workflowStatus'] as String;
                        return Card(
                          margin: const EdgeInsets.only(bottom: 8),
                          child: ListTile(
                            title: Text(
                              m['primaryTitle'] as String,
                              style:
                                  const TextStyle(fontWeight: FontWeight.w600),
                            ),
                            subtitle: Text(
                              '$status · v${m['currentVersion']} · ${(m['availableLanguages'] as List<dynamic>).join(', ').toUpperCase()}',
                            ),
                            trailing: const Icon(Icons.chevron_right),
                            onTap: () => Navigator.of(context)
                                .push(
                                  MaterialPageRoute(
                                    builder: (_) => AdminMezmurWorkflowScreen(
                                      mezmurId: m['id'] as String,
                                    ),
                                  ),
                                )
                                .then((_) => _load()),
                          ),
                        );
                      },
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

class AdminMezmurWorkflowScreen extends ConsumerStatefulWidget {
  final String mezmurId;
  const AdminMezmurWorkflowScreen({super.key, required this.mezmurId});

  @override
  ConsumerState<AdminMezmurWorkflowScreen> createState() =>
      _AdminMezmurWorkflowScreenState();
}

class _AdminMezmurWorkflowScreenState
    extends ConsumerState<AdminMezmurWorkflowScreen> {
  Map<String, dynamic>? _detail;
  List<Map<String, dynamic>> _revisions = [];
  bool _loading = true;
  bool _busy = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final api = ref.read(adminApiClientProvider);
      final results = await Future.wait<dynamic>([
        api.getMezmur(widget.mezmurId),
        api.listRevisions(widget.mezmurId),
      ]);
      if (mounted) {
        setState(() {
          _detail = results[0] as Map<String, dynamic>;
          _revisions = results[1] as List<Map<String, dynamic>>;
          _loading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = e.toString();
          _loading = false;
        });
      }
    }
  }

  Future<void> _run(Future<void> Function() action, String msg) async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await action();
      await _load();
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(msg)));
      }
    } catch (e) {
      if (mounted) setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<String?> _promptReason(String title) async {
    final ctrl = TextEditingController();
    return showDialog<String>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(title),
        content: TextField(
          controller: ctrl,
          autofocus: true,
          decoration: const InputDecoration(hintText: 'Enter reason / notes'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, ctrl.text.trim()),
            child: const Text('Confirm'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(adminAuthProvider).user;
    final detail = _detail;
    final api = ref.read(adminApiClientProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(detail?['primaryTitle'] as String? ?? 'Mezmur Workflow'),
        actions: [
          if (detail != null && user?.canEdit == true)
            IconButton(
              icon: const Icon(Icons.edit_outlined),
              onPressed: () => Navigator.of(context)
                  .push(
                    MaterialPageRoute(
                      builder: (_) =>
                          AdminMezmurEditorScreen(existingMezmur: detail),
                    ),
                  )
                  .then((_) => _load()),
            ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : detail == null
              ? Center(child: Text(_error ?? 'Not found'))
              : ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    if (_error != null)
                      Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(12),
                        color: AppTokens.brandOrthodoxRed.withValues(alpha: 0.1),
                        child: Text(_error!,
                            style:
                                const TextStyle(color: AppTokens.brandDarkRed)),
                      ),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              detail['primaryTitle'] as String,
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'Status: ${detail['workflowStatus']} · Version v${detail['currentVersion']}',
                            ),
                            if (detail['rejectionReason'] != null) ...[
                              const SizedBox(height: 8),
                              Text(
                                'Notes: ${detail['rejectionReason']}',
                                style: const TextStyle(
                                    color: AppTokens.brandDarkRed),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Workflow Actions
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        if (user?.canEdit == true &&
                            (detail['workflowStatus'] == 'DRAFT' ||
                                detail['workflowStatus'] ==
                                    'CHANGES_REQUESTED'))
                          FilledButton(
                            onPressed: _busy
                                ? null
                                : () => _run(
                                    () => api.submitForReview(widget.mezmurId),
                                    'Submitted for review'),
                            child: const Text('Submit for Review'),
                          ),
                        if (user?.canReview == true &&
                            detail['workflowStatus'] == 'SUBMITTED_FOR_REVIEW')
                          FilledButton(
                            onPressed: _busy
                                ? null
                                : () => _run(
                                    () => api.startReview(widget.mezmurId),
                                    'Review started'),
                            child: const Text('Start Review'),
                          ),
                        if (user?.canReview == true &&
                            (detail['workflowStatus'] ==
                                    'SUBMITTED_FOR_REVIEW' ||
                                detail['workflowStatus'] == 'UNDER_REVIEW')) ...[
                          FilledButton(
                            style: FilledButton.styleFrom(
                              backgroundColor: AppTokens.brandDeepForestGreen,
                            ),
                            onPressed: _busy
                                ? null
                                : () => _run(
                                    () => api.approveMezmur(widget.mezmurId),
                                    'Mezmur approved'),
                            child: const Text('Approve'),
                          ),
                          OutlinedButton(
                            onPressed: _busy
                                ? null
                                : () async {
                                    final reason =
                                        await _promptReason('Request Changes');
                                    if (reason != null && reason.isNotEmpty) {
                                      await _run(
                                          () => api.requestChangesMezmur(
                                              widget.mezmurId, reason),
                                          'Changes requested');
                                    }
                                  },
                            child: const Text('Request Changes'),
                          ),
                          OutlinedButton(
                            onPressed: _busy
                                ? null
                                : () async {
                                    final reason =
                                        await _promptReason('Reject Mezmur');
                                    if (reason != null && reason.isNotEmpty) {
                                      await _run(
                                          () => api.rejectMezmur(
                                              widget.mezmurId, reason),
                                          'Mezmur rejected');
                                    }
                                  },
                            child: const Text('Reject'),
                          ),
                        ],
                        if (user?.canPublish == true &&
                            detail['workflowStatus'] == 'APPROVED')
                          FilledButton(
                            style: FilledButton.styleFrom(
                              backgroundColor: AppTokens.brandBurgundy,
                            ),
                            onPressed: _busy
                                ? null
                                : () => _run(
                                    () => api.publishMezmur(widget.mezmurId),
                                    'Published & sync event emitted'),
                            child: const Text('Publish'),
                          ),
                      ],
                    ),

                    const SizedBox(height: 20),
                    Text('Immutable Revision History',
                        style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 8),
                    if (_revisions.isEmpty)
                      const Text('No published revisions yet.')
                    else
                      ..._revisions.map(
                        (rev) => Card(
                          child: ListTile(
                            title: Text(
                              'Revision v${rev['revisionNumber']} — ${rev['changeSummary'] ?? 'Published'}',
                            ),
                            subtitle: Text(
                              '${rev['publishedAt']}\nSHA-256: ${(rev['checksum'] as String).substring(0, 16)}…',
                            ),
                            isThreeLine: true,
                          ),
                        ),
                      ),
                  ],
                ),
    );
  }
}
