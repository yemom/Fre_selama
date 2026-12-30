import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_tokens.dart';
import '../providers/admin_auth_provider.dart';

class AdminUsersScreen extends ConsumerStatefulWidget {
  const AdminUsersScreen({super.key});

  @override
  ConsumerState<AdminUsersScreen> createState() => _AdminUsersScreenState();
}

class _AdminUsersScreenState extends ConsumerState<AdminUsersScreen> {
  List<Map<String, dynamic>> _users = [];
  String _search = '';
  String _roleFilter = 'ALL';
  String _statusFilter = 'ALL';
  bool _loading = true;
  String? _error;

  static const _roles = ['ALL', 'SUPER_ADMIN', 'REVIEWER', 'EDITOR', 'USER'];
  static const _statuses = ['ALL', 'ACTIVE', 'SUSPENDED', 'DEACTIVATED'];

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
      final list = await ref.read(adminApiClientProvider).listUsers(
            q: _search,
            role: _roleFilter,
            status: _statusFilter,
          );
      if (mounted) {
        setState(() {
          _users = list;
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
    final currentAdmin = ref.watch(adminAuthProvider).user;

    return Scaffold(
      appBar: AppBar(title: const Text('Administrator Management')),
      floatingActionButton: currentAdmin?.isSuperAdmin == true
          ? FloatingActionButton.extended(
              backgroundColor: AppTokens.brandBurgundy,
              foregroundColor: AppTokens.brandIvory,
              onPressed: () => Navigator.of(context)
                  .push(
                    MaterialPageRoute(
                      builder: (_) => const CreateAdminUserScreen(),
                    ),
                  )
                  .then((created) {
                if (created == true) _load();
              }),
              icon: const Icon(Icons.person_add_alt_1),
              label: const Text('Create Admin'),
            )
          : null,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 8),
            child: Column(
              children: [
                TextField(
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.search),
                    hintText: 'Search by name or email...',
                    border: OutlineInputBorder(),
                    isDense: true,
                  ),
                  onChanged: (v) {
                    _search = v;
                    _load();
                  },
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        initialValue: _roleFilter,
                        decoration: const InputDecoration(
                          labelText: 'Role',
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                        items: _roles
                            .map((r) =>
                                DropdownMenuItem(value: r, child: Text(r)))
                            .toList(),
                        onChanged: (v) {
                          if (v != null) {
                            _roleFilter = v;
                            _load();
                          }
                        },
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        initialValue: _statusFilter,
                        decoration: const InputDecoration(
                          labelText: 'Status',
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                        items: _statuses
                            .map((s) =>
                                DropdownMenuItem(value: s, child: Text(s)))
                            .toList(),
                        onChanged: (v) {
                          if (v != null) {
                            _statusFilter = v;
                            _load();
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (_error != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: Text(_error!,
                  style: const TextStyle(color: AppTokens.brandDarkRed)),
            ),
          Expanded(
            child: _loading
                ? const Center(child: CircularProgressIndicator())
                : RefreshIndicator(
                    onRefresh: _load,
                    child: ListView.builder(
                      padding: const EdgeInsets.fromLTRB(14, 4, 14, 88),
                      itemCount: _users.length,
                      itemBuilder: (context, index) {
                        final u = _users[index];
                        final roles =
                            (u['roles'] as List<dynamic>).join(', ');
                        final status = (u['status'] as String?) ??
                            ((u['active'] as bool) ? 'ACTIVE' : 'DEACTIVATED');
                        return Card(
                          margin: const EdgeInsets.only(bottom: 8),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: AppTokens.brandBurgundy
                                  .withValues(alpha: 0.12),
                              child: const Icon(
                                Icons.admin_panel_settings_outlined,
                                color: AppTokens.brandBurgundy,
                              ),
                            ),
                            title: Text(
                              u['fullName'] as String,
                              style:
                                  const TextStyle(fontWeight: FontWeight.w600),
                            ),
                            subtitle: Text(
                              '${u['email']}\n$roles · $status',
                            ),
                            isThreeLine: true,
                            trailing: const Icon(Icons.chevron_right),
                            onTap: () => Navigator.of(context)
                                .push(
                                  MaterialPageRoute(
                                    builder: (_) => AdminUserDetailScreen(
                                      userId: u['id'] as String,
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

class CreateAdminUserScreen extends ConsumerStatefulWidget {
  const CreateAdminUserScreen({super.key});

  @override
  ConsumerState<CreateAdminUserScreen> createState() =>
      _CreateAdminUserScreenState();
}

class _CreateAdminUserScreenState extends ConsumerState<CreateAdminUserScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  String _role = 'EDITOR';
  String _status = 'ACTIVE';
  bool _confirmedSuperAdmin = false;
  bool _saving = false;
  String? _error;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    if (_role == 'SUPER_ADMIN' && !_confirmedSuperAdmin) {
      setState(() {
        _error =
            'Please confirm that this account will receive full SUPER_ADMIN privileges.';
      });
      return;
    }
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await ref.read(adminApiClientProvider).createAdminUser({
        'fullName': _nameCtrl.text.trim(),
        'email': _emailCtrl.text.trim(),
        'phoneNumber':
            _phoneCtrl.text.trim().isEmpty ? null : _phoneCtrl.text.trim(),
        'password': _passwordCtrl.text,
        'preferredLanguage': 'am',
        'status': _status,
        'roles': [_role],
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Administrator account created')),
        );
        Navigator.of(context).pop(true);
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = e.toString();
          _saving = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentAdmin = ref.watch(adminAuthProvider).user;
    final availableRoles = currentAdmin?.isSuperAdmin == true
        ? ['SUPER_ADMIN', 'REVIEWER', 'EDITOR', 'USER']
        : ['REVIEWER', 'EDITOR', 'USER'];

    return Scaffold(
      appBar: AppBar(title: const Text('Create Administrator')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            if (_error != null)
              Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(12),
                color: AppTokens.brandOrthodoxRed.withValues(alpha: 0.1),
                child: Text(_error!,
                    style: const TextStyle(color: AppTokens.brandDarkRed)),
              ),
            TextFormField(
              controller: _nameCtrl,
              decoration: const InputDecoration(
                labelText: 'Full Name *',
                border: OutlineInputBorder(),
              ),
              validator: (v) =>
                  v == null || v.trim().isEmpty ? 'Full name is required' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _emailCtrl,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Email Address *',
                border: OutlineInputBorder(),
              ),
              validator: (v) => v == null || !v.contains('@')
                  ? 'Valid email is required'
                  : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _phoneCtrl,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: 'Phone Number (optional)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _passwordCtrl,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Temporary Password (min 8 chars) *',
                border: OutlineInputBorder(),
              ),
              validator: (v) => v == null || v.length < 8
                  ? 'Minimum 8 characters required'
                  : null,
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: availableRoles.contains(_role)
                  ? _role
                  : availableRoles.first,
              decoration: const InputDecoration(
                labelText: 'Role *',
                border: OutlineInputBorder(),
              ),
              items: availableRoles
                  .map((r) => DropdownMenuItem(value: r, child: Text(r)))
                  .toList(),
              onChanged: (v) {
                if (v != null) {
                  setState(() {
                    _role = v;
                    _confirmedSuperAdmin = false;
                  });
                }
              },
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _status,
              decoration: const InputDecoration(
                labelText: 'Account Status',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(value: 'ACTIVE', child: Text('ACTIVE')),
                DropdownMenuItem(value: 'SUSPENDED', child: Text('SUSPENDED')),
              ],
              onChanged: (v) {
                if (v != null) setState(() => _status = v);
              },
            ),
            if (_role == 'SUPER_ADMIN') ...[
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppTokens.brandBurgundy.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppTokens.brandBurgundy),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'SUPER_ADMIN Full Access Warning',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: AppTokens.brandBurgundy,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'This account will receive full administrative privileges, including user/role management and publishing.',
                      style: TextStyle(fontSize: 12.5),
                    ),
                    CheckboxListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text(
                        'I confirm granting full SUPER_ADMIN privileges',
                        style: TextStyle(fontSize: 13),
                      ),
                      value: _confirmedSuperAdmin,
                      onChanged: (v) => setState(
                          () => _confirmedSuperAdmin = v ?? false),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 20),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: AppTokens.brandBurgundy,
                foregroundColor: AppTokens.brandIvory,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              onPressed: _saving ? null : _submit,
              child: Text(_saving ? 'Creating...' : 'Save Administrator'),
            ),
            const SizedBox(height: 8),
            OutlinedButton(
              onPressed: _saving ? null : () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
          ],
        ),
      ),
    );
  }
}

class AdminUserDetailScreen extends ConsumerStatefulWidget {
  final String userId;
  const AdminUserDetailScreen({super.key, required this.userId});

  @override
  ConsumerState<AdminUserDetailScreen> createState() =>
      _AdminUserDetailScreenState();
}

class _AdminUserDetailScreenState extends ConsumerState<AdminUserDetailScreen> {
  Map<String, dynamic>? _user;
  List<Map<String, dynamic>> _logs = [];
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
      final api = ref.read(adminApiClientProvider);
      final results = await Future.wait<dynamic>([
        api.getUser(widget.userId),
        api.getUserAuditLogs(widget.userId),
      ]);
      if (mounted) {
        setState(() {
          _user = results[0] as Map<String, dynamic>;
          final auditPage = results[1] as Map<String, dynamic>;
          _logs = (auditPage['items'] as List<dynamic>)
              .cast<Map<String, dynamic>>();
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

  Future<void> _setStatus(String status) async {
    try {
      await ref
          .read(adminApiClientProvider)
          .updateUserStatus(widget.userId, status);
      await _load();
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Status updated to $status')));
      }
    } catch (e) {
      if (mounted) setState(() => _error = e.toString());
    }
  }

  Future<void> _resetPasswordDialog() async {
    final ctrl = TextEditingController();
    final pass = await showDialog<String>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Reset Password'),
        content: TextField(
          controller: ctrl,
          obscureText: true,
          decoration: const InputDecoration(
            labelText: 'New Temporary Password (min 8 chars)',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, ctrl.text),
            child: const Text('Reset'),
          ),
        ],
      ),
    );
    if (pass != null && pass.length >= 8) {
      try {
        await ref
            .read(adminApiClientProvider)
            .resetUserPassword(widget.userId, pass);
        await _load();
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
                content: Text('Temporary password set & tokens revoked')),
          );
        }
      } catch (e) {
        if (mounted) setState(() => _error = e.toString());
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = _user;

    return Scaffold(
      appBar: AppBar(
          title: Text(user?['fullName'] as String? ?? 'Administrator Details')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : user == null
              ? Center(child: Text(_error ?? 'User not found'))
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
                            Text(user['fullName'] as String,
                                style: Theme.of(context).textTheme.titleLarge),
                            const SizedBox(height: 4),
                            Text(user['email'] as String),
                            if (user['phoneNumber'] != null)
                              Text('Phone: ${user['phoneNumber']}'),
                            const SizedBox(height: 8),
                            Text(
                                'Roles: ${(user['roles'] as List<dynamic>).join(', ')}'),
                            Text(
                                'Status: ${user['status'] ?? ((user['active'] as bool) ? 'ACTIVE' : 'DEACTIVATED')}'),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        FilledButton(
                          style: FilledButton.styleFrom(
                              backgroundColor: AppTokens.brandDeepForestGreen),
                          onPressed: () => _setStatus('ACTIVE'),
                          child: const Text('Activate'),
                        ),
                        OutlinedButton(
                          onPressed: () => _setStatus('SUSPENDED'),
                          child: const Text('Suspend'),
                        ),
                        OutlinedButton(
                          onPressed: () => _setStatus('DEACTIVATED'),
                          child: const Text('Deactivate'),
                        ),
                        OutlinedButton(
                          onPressed: _resetPasswordDialog,
                          child: const Text('Reset Password'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Text('Audit History',
                        style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 8),
                    if (_logs.isEmpty)
                      const Text('No audit history for this account.')
                    else
                      ..._logs.map(
                        (l) => Card(
                          child: ListTile(
                            title: Text(l['action'] as String,
                                style: const TextStyle(
                                    fontWeight: FontWeight.w600)),
                            subtitle: Text(
                                '${l['details'] ?? ''}\n${l['createdAt']}'),
                            isThreeLine: true,
                          ),
                        ),
                      ),
                  ],
                ),
    );
  }
}
