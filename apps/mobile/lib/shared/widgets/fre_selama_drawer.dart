import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/app_tokens.dart';
import '../../features/about/about_screen.dart';
import '../../features/admin/presentation/providers/admin_auth_provider.dart';
import '../../features/admin/presentation/screens/admin_dashboard_screen.dart';
import '../../features/admin/presentation/screens/admin_login_screen.dart';
import '../../features/history/history_screen.dart';
import '../../features/settings/settings_screen.dart';

class FreSelamaDrawer extends ConsumerWidget {
  final int currentTabIndex;
  final ValueChanged<int> onSelectTab;

  const FreSelamaDrawer({
    super.key,
    required this.currentTabIndex,
    required this.onSelectTab,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final adminAuth = ref.watch(adminAuthProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Drawer(
      backgroundColor: isDark ? AppTokens.darkSurface : AppTokens.brandIvory,
      child: SafeArea(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            // Header
            Container(
              padding: const EdgeInsets.fromLTRB(18, 20, 18, 18),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppTokens.brandBurgundy,
                    AppTokens.brandDarkRed,
                  ],
                ),
                border: Border(
                  bottom: BorderSide(
                    color: AppTokens.brandTraditionalGold,
                    width: 1.5,
                  ),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Image.asset(
                        'assets/branding/fre_selama_logo.png',
                        width: 52,
                        height: 52,
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'ፍሬ ሰላማ ሰ/ት ቤት',
                              style: TextStyle(
                                color: AppTokens.brandIvory,
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                fontFamilyFallback:
                                    AppTokens.ethiopicFallbackFonts,
                              ),
                            ),
                            SizedBox(height: 2),
                            Text(
                              'Ethiopian Orthodox Tewahedo Sunday School',
                              style: TextStyle(
                                color: AppTokens.brandWarmParchment,
                                fontSize: 11.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  if (adminAuth.isAuthenticated) ...[
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.25),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: AppTokens.brandTraditionalGold
                              .withValues(alpha: 0.6),
                        ),
                      ),
                      child: Text(
                        '${adminAuth.user!.fullName} · ${adminAuth.user!.primaryRole}',
                        style: const TextStyle(
                          color: AppTokens.brandTraditionalGold,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),

            const SizedBox(height: 8),

            // NORMAL USER NAVIGATION
            _DrawerSectionLabel('Mezmur Library'),
            _DrawerNavTile(
              icon: Icons.home_outlined,
              label: 'Home',
              selected: currentTabIndex == 0,
              onTap: () {
                Navigator.pop(context);
                onSelectTab(0);
              },
            ),
            _DrawerNavTile(
              icon: Icons.grid_view_outlined,
              label: 'Categories',
              selected: currentTabIndex == 1,
              onTap: () {
                Navigator.pop(context);
                onSelectTab(1);
              },
            ),
            _DrawerNavTile(
              icon: Icons.search,
              label: 'Search',
              selected: currentTabIndex == 2,
              onTap: () {
                Navigator.pop(context);
                onSelectTab(2);
              },
            ),
            _DrawerNavTile(
              icon: Icons.favorite_border,
              label: 'Favorites',
              selected: currentTabIndex == 3,
              onTap: () {
                Navigator.pop(context);
                onSelectTab(3);
              },
            ),
            _DrawerNavTile(
              icon: Icons.library_books_outlined,
              label: 'My Collections',
              selected: currentTabIndex == 4,
              onTap: () {
                Navigator.pop(context);
                onSelectTab(4);
              },
            ),
            _DrawerNavTile(
              icon: Icons.history,
              label: 'Reading History',
              selected: false,
              onTap: () {
                Navigator.pop(context);
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const HistoryScreen()),
                );
              },
            ),

            const Divider(indent: 16, endIndent: 16),

            // GENERAL
            _DrawerSectionLabel('General'),
            _DrawerNavTile(
              icon: Icons.tune,
              label: 'Settings',
              selected: false,
              onTap: () {
                Navigator.pop(context);
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const SettingsScreen()),
                );
              },
            ),
            _DrawerNavTile(
              icon: Icons.text_fields,
              label: 'Text Appearance',
              selected: false,
              onTap: () {
                Navigator.pop(context);
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const SettingsScreen()),
                );
              },
            ),
            _DrawerNavTile(
              icon: Icons.share_outlined,
              label: 'Share Application',
              selected: false,
              onTap: () {
                Navigator.pop(context);
                Clipboard.setData(
                  const ClipboardData(
                    text:
                        'ፍሬ ሰላማ ሰ/ት ቤት — Ethiopian Orthodox Tewahedo Mezmur Library',
                  ),
                );
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Application share text copied'),
                  ),
                );
              },
            ),
            _DrawerNavTile(
              icon: Icons.info_outline,
              label: 'About',
              selected: false,
              onTap: () {
                Navigator.pop(context);
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const AboutScreen()),
                );
              },
            ),

            const Divider(indent: 16, endIndent: 16),

            // ADMINISTRATION
            _DrawerSectionLabel('Administration'),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              child: ListTile(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: const BorderSide(
                    color: AppTokens.brandWarmGold,
                    width: 1,
                  ),
                ),
                tileColor: adminAuth.isAuthenticated
                    ? AppTokens.brandBurgundy.withValues(alpha: 0.1)
                    : null,
                leading: const Icon(
                  Icons.admin_panel_settings_outlined,
                  color: AppTokens.brandBurgundy,
                ),
                title: Text(
                  adminAuth.isAuthenticated
                      ? 'Administrator Dashboard'
                      : 'Administration',
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                subtitle: Text(
                  adminAuth.isAuthenticated
                      ? '${adminAuth.user!.fullName} (${adminAuth.user!.primaryRole})'
                      : 'Super Admin, Reviewer & Editor Login',
                  style: const TextStyle(fontSize: 11.5),
                ),
                trailing: const Icon(Icons.chevron_right, size: 20),
                onTap: () async {
                  final navigator = Navigator.of(context);
                  navigator.pop();
                  if (!adminAuth.isAuthenticated) {
                    await ref.read(adminAuthProvider.notifier).restoreSession();
                  }
                  final restoredAuth = ref.read(adminAuthProvider);
                  navigator.push(
                    MaterialPageRoute(
                      builder: (_) => restoredAuth.isAuthenticated
                          ? const AdminDashboardScreen()
                          : const AdminLoginScreen(),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

class _DrawerSectionLabel extends StatelessWidget {
  final String text;
  const _DrawerSectionLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 10, 18, 4),
      child: Text(
        text.toUpperCase(),
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.8,
              color: AppTokens.brandWarmGold,
            ),
      ),
    );
  }
}

class _DrawerNavTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _DrawerNavTile({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
      child: ListTile(
        dense: true,
        selected: selected,
        selectedTileColor: AppTokens.brandBurgundy,
        selectedColor: AppTokens.brandIvory,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: selected
              ? const BorderSide(color: AppTokens.brandTraditionalGold, width: 1)
              : BorderSide.none,
        ),
        leading: Icon(icon, size: 21),
        title: Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
          ),
        ),
        onTap: onTap,
      ),
    );
  }
}
