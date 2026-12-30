import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/app_providers.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../data/admin_api_client.dart';
import '../providers/admin_auth_provider.dart';
import 'admin_categories_screen.dart';
import 'admin_login_screen.dart';
import 'admin_mezmur_editor_screen.dart';
import 'admin_mezmur_list_screen.dart';
import 'admin_operations_screens.dart';
import 'admin_users_screen.dart';

class AdminDashboardScreen extends ConsumerStatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  ConsumerState<AdminDashboardScreen> createState() =>
      _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends ConsumerState<AdminDashboardScreen> {
  DashboardStatsDto? _stats;
  String? _error;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadStats();
  }

  Future<void> _loadStats() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final stats = await ref.read(adminApiClientProvider).getDashboardStats();
      if (mounted) {
        setState(() {
          _stats = stats;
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

  Future<void> _logout() async {
    await ref.read(adminAuthProvider.notifier).logout();
    if (mounted) {
      Navigator.of(context).popUntil((route) => route.isFirst);
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = ref.watch(adminAuthProvider);
    final user = auth.user;

    if (user == null || !user.isStaff) {
      return const AdminLoginScreen();
    }

    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTokens.brandBurgundy,
        foregroundColor: AppTokens.brandIvory,
        title: Row(
          children: [
            Image.asset(
              'assets/branding/fre_selama_logo.png',
              width: 28,
              height: 28,
            ),
            const SizedBox(width: 10),
            const Expanded(
              child: Text(
                'Administrator Dashboard',
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Refresh Statistics',
            icon: const Icon(Icons.refresh),
            onPressed: _loadStats,
          ),
          IconButton(
            tooltip: 'Logout',
            icon: const Icon(Icons.logout),
            onPressed: _logout,
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _loadStats,
        child: ListView(
          padding: const EdgeInsets.all(AppTokens.spaceMd),
          children: [
            // Signed-in Admin Profile Banner
            Container(
              padding: const EdgeInsets.all(AppTokens.spaceMd),
              decoration: BoxDecoration(
                color: AppTokens.brandWarmParchment.withValues(alpha: 0.65),
                borderRadius: BorderRadius.circular(AppTokens.radiusMd),
                border: Border.all(color: AppTokens.brandWarmGold),
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    backgroundColor: AppTokens.brandBurgundy,
                    foregroundColor: AppTokens.brandIvory,
                    child: Icon(Icons.verified_user_outlined),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          user.fullName,
                          style: theme.textTheme.titleMedium,
                        ),
                        Text(
                          '${user.email} · ${user.primaryRole}',
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: _logout,
                    child: const Text('Logout'),
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppTokens.spaceMd),

            if (_error != null)
              Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppTokens.brandOrthodoxRed.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(AppTokens.radiusSm),
                ),
                child: Text(
                  'Offline or API error: $_error',
                  style: const TextStyle(color: AppTokens.brandDarkRed),
                ),
              ),

            // Overview Statistics Grid
            Text(
              'Library Overview',
              style: theme.textTheme.titleMedium?.copyWith(
                color: AppTokens.brandBurgundy,
              ),
            ),
            const SizedBox(height: 8),
            if (_loading)
              const Padding(
                padding: EdgeInsets.all(24),
                child: Center(child: CircularProgressIndicator()),
              )
            else if (_stats != null)
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 1.85,
                children: [
                  _StatTile('Total Mezmur', '${_stats!.totalMezmurs}',
                      Icons.library_music_outlined),
                  _StatTile('Published', '${_stats!.publishedMezmurs}',
                      Icons.public),
                  _StatTile('Drafts', '${_stats!.draftMezmurs}',
                      Icons.edit_note),
                  _StatTile('Pending Review',
                      '${_stats!.pendingReviewMezmurs}', Icons.rate_review),
                  _StatTile('Categories', '${_stats!.categoriesCount}',
                      Icons.category_outlined),
                  _StatTile('Artists', '${_stats!.artistsCount}',
                      Icons.person_outline),
                  _StatTile('Languages', '${_stats!.languagesCount}',
                      Icons.translate),
                  _StatTile('Sync Cursor', '#${_stats!.latestSyncCursor}',
                      Icons.sync),
                ],
              ),

            const SizedBox(height: AppTokens.spaceLg),

            Text(
              'Administration',
              style: theme.textTheme.titleMedium?.copyWith(
                color: AppTokens.brandBurgundy,
              ),
            ),
            const SizedBox(height: 8),

            if (user.canEdit)
              _AdminActionCard(
                icon: Icons.add_circle_outline,
                title: 'Add New Mezmur',
                subtitle: 'Multi-step editor with multilingual lyrics & preview',
                highlight: true,
                onTap: () => Navigator.of(context)
                    .push(
                      MaterialPageRoute(
                        builder: (_) => const AdminMezmurEditorScreen(),
                      ),
                    )
                    .then((_) => _loadStats()),
              ),

            if (user.canEdit || user.canReview || user.canPublish)
              _AdminActionCard(
                icon: Icons.menu_book_outlined,
                title: 'Manage Mezmur',
                subtitle: 'Edit drafts, view revisions, and publish updates',
                onTap: () => Navigator.of(context)
                    .push(
                      MaterialPageRoute(
                        builder: (_) => const AdminMezmurListScreen(),
                      ),
                    )
                    .then((_) => _loadStats()),
              ),

            if (user.canManageTaxonomy)
              _AdminActionCard(
                icon: Icons.category_outlined,
                title: 'Manage Categories',
                subtitle: 'Create, edit, localize, and order categories',
                onTap: () => Navigator.of(context)
                    .push(
                      MaterialPageRoute(
                        builder: (_) => const AdminCategoriesScreen(),
                      ),
                    )
                    .then((_) => _loadStats()),
              ),

            if (user.canReview)
              _AdminActionCard(
                icon: Icons.fact_check_outlined,
                title: 'Review Queue',
                subtitle: 'Inspect submitted Mezmurs, approve or request changes',
                onTap: () => Navigator.of(context)
                    .push(
                      MaterialPageRoute(
                        builder: (_) => const AdminMezmurListScreen(
                          initialFilter: 'SUBMITTED_FOR_REVIEW',
                          titleOverride: 'Review Queue',
                        ),
                      ),
                    )
                    .then((_) => _loadStats()),
              ),

            if (user.canReview)
              _AdminActionCard(
                icon: Icons.inbox_outlined,
                title: 'Contributions',
                subtitle: 'Moderate community lyric suggestions',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => const AdminContributionsScreen(),
                  ),
                ),
              ),

            _AdminActionCard(
              icon: Icons.sync,
              title: 'Synchronization Status',
              subtitle: 'Trigger mobile library sync from server',
              onTap: () async {
                await ref.read(syncProvider.notifier).syncNow();
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Synchronization triggered')),
                  );
                }
              },
            ),

            if (user.canManageUsers)
              _AdminActionCard(
                icon: Icons.manage_accounts_outlined,
                title: 'User Management',
                subtitle: 'View staff & user roles',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => const AdminUsersScreen(),
                  ),
                ),
              ),

            if (user.canViewAudit)
              _AdminActionCard(
                icon: Icons.history_edu_outlined,
                title: 'Audit Logs',
                subtitle: 'Inspect authentication and publishing audit trail',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => const AdminAuditLogsScreen(),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _StatTile(this.label, this.value, this.icon);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(AppTokens.radiusMd),
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppTokens.brandBurgundy, size: 22),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AdminActionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool highlight;
  final VoidCallback onTap;

  const _AdminActionCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.highlight = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTokens.radiusMd),
        side: BorderSide(
          color: highlight
              ? AppTokens.brandTraditionalGold
              : Theme.of(context).dividerColor,
          width: highlight ? 1.5 : 1,
        ),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: AppTokens.brandBurgundy.withValues(alpha: 0.12),
          child: Icon(icon, color: AppTokens.brandBurgundy),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(subtitle, maxLines: 2, overflow: TextOverflow.ellipsis),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
