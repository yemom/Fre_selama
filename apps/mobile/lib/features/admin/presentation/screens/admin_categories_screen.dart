import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_tokens.dart';
import '../providers/admin_auth_provider.dart';

class AdminCategoriesScreen extends ConsumerStatefulWidget {
  const AdminCategoriesScreen({super.key});

  @override
  ConsumerState<AdminCategoriesScreen> createState() =>
      _AdminCategoriesScreenState();
}

class _AdminCategoriesScreenState extends ConsumerState<AdminCategoriesScreen> {
  List<Map<String, dynamic>> _categories = [];
  String _search = '';
  bool _loading = true;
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
      final list = await ref.read(adminApiClientProvider).listCategories();
      if (mounted) {
        setState(() {
          _categories = list;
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

  Future<void> _openEditor([Map<String, dynamic>? existing]) async {
    final nameCtrl = TextEditingController(text: existing?['name'] as String? ?? '');
    final nativeCtrl =
        TextEditingController(text: existing?['nativeName'] as String? ?? '');
    final slugCtrl = TextEditingController(text: existing?['slug'] as String? ?? '');
    final descCtrl =
        TextEditingController(text: existing?['description'] as String? ?? '');
    final orderCtrl = TextEditingController(
      text: ((existing?['displayOrder'] as num?)?.toInt() ??
              (_categories.length + 1))
          .toString(),
    );
    bool active = (existing?['active'] as bool?) ?? true;
    String? parentId = existing?['parentId'] as String?;

    final saved = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => Padding(
          padding: EdgeInsets.fromLTRB(
            18,
            8,
            18,
            MediaQuery.of(ctx).viewInsets.bottom + 20,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  existing == null ? 'Create Category' : 'Edit Category',
                  style: Theme.of(ctx).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: nativeCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Localized / Native Name (e.g., ምስጋና) *',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: nameCtrl,
                  decoration: const InputDecoration(
                    labelText: 'English Name *',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: slugCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Slug (e.g., praise-thanksgiving) *',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: descCtrl,
                  maxLines: 2,
                  decoration: const InputDecoration(
                    labelText: 'Description',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<String?>(
                        initialValue: parentId,
                        decoration: const InputDecoration(
                          labelText: 'Parent Category',
                          border: OutlineInputBorder(),
                        ),
                        items: [
                          const DropdownMenuItem<String?>(
                            value: null,
                            child: Text('None (Top-level)'),
                          ),
                          ..._categories
                              .where((c) => c['id'] != existing?['id'])
                              .map(
                                (c) => DropdownMenuItem<String?>(
                                  value: c['id'] as String,
                                  child: Text(c['nativeName'] as String),
                                ),
                              ),
                        ],
                        onChanged: (v) => setModalState(() => parentId = v),
                      ),
                    ),
                    const SizedBox(width: 10),
                    SizedBox(
                      width: 96,
                      child: TextField(
                        controller: orderCtrl,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Order',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                  ],
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Active'),
                  value: active,
                  onChanged: (v) => setModalState(() => active = v),
                ),
                const SizedBox(height: 8),
                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: AppTokens.brandBurgundy,
                    foregroundColor: AppTokens.brandIvory,
                  ),
                  onPressed: () async {
                    if (nativeCtrl.text.trim().isEmpty ||
                        nameCtrl.text.trim().isEmpty) {
                      return;
                    }
                    final slug = slugCtrl.text.trim().isNotEmpty
                        ? slugCtrl.text.trim()
                        : nameCtrl.text
                            .trim()
                            .toLowerCase()
                            .replaceAll(RegExp(r'[^a-z0-9]+'), '-');
                    final payload = {
                      'slug': slug,
                      'name': nameCtrl.text.trim(),
                      'nativeName': nativeCtrl.text.trim(),
                      'description': descCtrl.text.trim(),
                      'displayOrder': int.tryParse(orderCtrl.text.trim()) ?? 1,
                      'active': active,
                      'parentId': parentId,
                    };
                    final api = ref.read(adminApiClientProvider);
                    if (existing == null) {
                      await api.createCategory(payload);
                    } else {
                      await api.updateCategory(
                          existing['id'] as String, payload);
                    }
                    if (ctx.mounted) Navigator.pop(ctx, true);
                  },
                  child: Text(existing == null ? 'Create Category' : 'Save'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    if (saved == true) {
      await _load();
    }
  }

  Future<void> _deleteCategory(Map<String, dynamic> cat) async {
    try {
      await ref
          .read(adminApiClientProvider)
          .deleteCategory(cat['id'] as String);
      await _load();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.toString())),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _search.trim().isEmpty
        ? _categories
        : _categories.where((c) {
            final q = _search.toLowerCase();
            return (c['name'] as String).toLowerCase().contains(q) ||
                (c['nativeName'] as String).toLowerCase().contains(q);
          }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Manage Categories')),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppTokens.brandBurgundy,
        foregroundColor: AppTokens.brandIvory,
        onPressed: () => _openEditor(),
        icon: const Icon(Icons.add),
        label: const Text('New Category'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(AppTokens.spaceMd),
            child: TextField(
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Search categories...',
                border: OutlineInputBorder(),
              ),
              onChanged: (v) => setState(() => _search = v),
            ),
          ),
          if (_error != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(_error!,
                  style: const TextStyle(color: AppTokens.brandDarkRed)),
            ),
          Expanded(
            child: _loading
                ? const Center(child: CircularProgressIndicator())
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 88),
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final c = filtered[index];
                      final isActive = (c['active'] as bool?) ?? true;
                      return Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: ListTile(
                          title: Text(
                            '${c['nativeName']} (${c['name']})',
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          subtitle: Text(
                            'Order: ${c['displayOrder']} · ${isActive ? 'Active' : 'Inactive'}',
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.edit_outlined),
                                onPressed: () => _openEditor(c),
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete_outline,
                                    color: AppTokens.brandOrthodoxRed),
                                onPressed: () => _deleteCategory(c),
                              ),
                            ],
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
