import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/database/app_database.dart';
import '../../core/localization/app_strings.dart';
import '../../core/providers/app_providers.dart';
import '../../core/theme/app_tokens.dart';
import '../../shared/widgets/manuscript_components.dart';
import '../../shared/widgets/fre_selama_logo.dart';
import '../categories/categories_screen.dart';
import '../catalog/mezmur_details_screen.dart';
import '../sync/data/sync_engine.dart';

class HomeScreen extends ConsumerStatefulWidget {
  final ValueChanged<int> onNavigateTab;

  const HomeScreen({super.key, required this.onNavigateTab});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  List<Mezmur> _featured = [];
  List<Mezmur> _recent = [];
  List<Mezmur> _recentlyRead = [];
  List<Category> _categories = [];

  @override
  void initState() {
    super.initState();
    _loadLocal();
    Future.microtask(() async {
      await ref.read(syncProvider.notifier).syncIfOnline();
      if (mounted) {
        await _loadLocal();
      }
    });
  }

  Future<void> _loadLocal() async {
    final repo = ref.read(mezmurRepositoryProvider);
    final results = await Future.wait([
      repo.getFeaturedMezmurs(),
      repo.getRecentMezmurs(),
      repo.getRecentlyRead(),
      repo.getCategories(),
    ]);
    if (!mounted) return;
    setState(() {
      _featured = results[0] as List<Mezmur>;
      _recent = results[1] as List<Mezmur>;
      _recentlyRead = results[2] as List<Mezmur>;
      _categories = results[3] as List<Category>;
    });
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<SyncStatusSnapshot>(syncProvider, (prev, next) {
      if (next.kind == SyncStatusKind.syncCompleted &&
          prev?.kind != SyncStatusKind.syncCompleted) {
        _loadLocal();
      }
    });
    final settings = ref.watch(settingsProvider);
    final sync = ref.watch(syncProvider);
    final strings = AppStrings(settings.languageCode);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Open Menu',
          icon: const Icon(Icons.menu),
          onPressed: () => Scaffold.of(context).openDrawer(),
        ),
        title: Row(
          children: [
            const FreSelamaLogo(size: 32),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(strings.appName, style: theme.textTheme.titleLarge, maxLines: 1, overflow: TextOverflow.ellipsis),
                Text(
                  _syncLabel(sync.kind, strings),
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: strings.syncNow,
            icon:
                sync.kind == SyncStatusKind.downloadingUpdates ||
                    sync.kind == SyncStatusKind.checkingForUpdates
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.sync),
            onPressed: () async {
              await ref.read(syncProvider.notifier).syncNow();
              await _loadLocal();
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await ref.read(syncProvider.notifier).syncNow();
          await _loadLocal();
        },
        child: ListView(
          padding: const EdgeInsets.all(AppTokens.spaceMd),
          children: [
            const _WelcomePanel(),
            const SizedBox(height: AppTokens.spaceMd),
            // Search shortcut
            InkWell(
              onTap: () => widget.onNavigateTab(2),
              borderRadius: BorderRadius.circular(AppTokens.radiusMd),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppTokens.spaceMd,
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surface,
                  borderRadius: BorderRadius.circular(AppTokens.radiusMd),
                  border: Border.all(color: theme.dividerColor),
                ),
                child: Row(
                  children: [
                    Icon(Icons.search, color: theme.colorScheme.primary),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        strings.searchHint,
                        style: theme.textTheme.bodySmall,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: AppTokens.spaceSm),
            Wrap(
              spacing: 8,
              children: [
                ActionChip(
                  avatar: const Icon(Icons.favorite_border, size: 17),
                  label: Text(strings.navFavorites),
                  onPressed: () => widget.onNavigateTab(3),
                ),
                ActionChip(
                  avatar: const Icon(Icons.library_books_outlined, size: 17),
                  label: Text(strings.navLibrary),
                  onPressed: () => widget.onNavigateTab(4),
                ),
              ],
            ),

            const SizedBox(height: AppTokens.spaceLg),

            if (_featured.isEmpty && _recent.isEmpty)
              _EmptyLibraryBanner(
                onSync: () async {
                  await ref.read(syncProvider.notifier).syncNow();
                  await _loadLocal();
                },
              ),

            if (_featured.isNotEmpty) ...[
              ManuscriptSectionTitle(strings.featuredMezmurs),
              const SizedBox(height: AppTokens.spaceSm),
              SizedBox(
                height: 128,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _featured.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemBuilder: (context, index) {
                    final m = _featured[index];
                    return SizedBox(
                      width: 220,
                      child: Card(
                        clipBehavior: Clip.antiAlias,
                        color: AppTokens.orthodoxGreenDeep,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(
                            AppTokens.radiusMd,
                          ),
                          onTap: () => _openDetails(m.id),
                          child: Ink(
                            decoration: const BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage(
                                  'assets/images/illuminated_page.png',
                                ),
                                fit: BoxFit.cover,
                              ),
                            ),
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                color: AppTokens.orthodoxGreenDeep.withValues(
                                  alpha: .70,
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(14),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      m.primaryTitle,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        color: AppTokens.lightBackground,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700,
                                        fontFamilyFallback:
                                            AppTokens.ethiopicFallbackFonts,
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        const Icon(
                                          Icons.auto_stories,
                                          size: 14,
                                          color: AppTokens.warmGoldSoft,
                                        ),
                                        const SizedBox(width: 6),
                                        Text(
                                          'v${m.currentVersion}',
                                          style: const TextStyle(
                                            color: AppTokens.warmGoldSoft,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: AppTokens.spaceLg),
            ],

            if (_categories.isNotEmpty) ...[
              ManuscriptSectionTitle(
                strings.navCategories,
                actionLabel: 'See all',
                onAction: () => widget.onNavigateTab(1),
              ),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _categories.take(6).map((c) {
                  return ActionChip(
                    label: Text(c.nativeName),
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => CategoryMezmursScreen(category: c),
                        ),
                      );
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: AppTokens.spaceLg),
            ],

            if (_recentlyRead.isNotEmpty) ...[
              ManuscriptSectionTitle(strings.recentlyRead),
              const SizedBox(height: AppTokens.spaceSm),
              ..._recentlyRead
                  .take(5)
                  .map(
                    (m) => _MezmurListTile(
                      mezmur: m,
                      onTap: () => _openDetails(m.id),
                    ),
                  ),
              const SizedBox(height: AppTokens.spaceLg),
            ],

            if (_recent.isNotEmpty) ...[
              ManuscriptSectionTitle(strings.recentlyAdded),
              const SizedBox(height: AppTokens.spaceSm),
              ..._recent.map(
                (m) =>
                    _MezmurListTile(mezmur: m, onTap: () => _openDetails(m.id)),
              ),
            ],
          ],
        ),
      ),
    );
  }

  void _openDetails(String id) {
    Navigator.of(context)
        .push(
          MaterialPageRoute(builder: (_) => MezmurDetailsScreen(mezmurId: id)),
        )
        .then((_) => _loadLocal());
  }

  String _syncLabel(SyncStatusKind kind, AppStrings strings) {
    return switch (kind) {
      SyncStatusKind.availableOffline => strings.offlineAvailable,
      SyncStatusKind.offlineMode => strings.offlineMode,
      SyncStatusKind.checkingForUpdates => 'Checking for updates...',
      SyncStatusKind.downloadingUpdates => 'Downloading updates...',
      SyncStatusKind.syncCompleted => 'Synchronization completed',
      SyncStatusKind.syncFailed => 'Synchronization failed',
      SyncStatusKind.newContentAvailable => 'New content available',
    };
  }
}

class _MezmurListTile extends StatelessWidget {
  final Mezmur mezmur;
  final VoidCallback onTap;

  const _MezmurListTile({required this.mezmur, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        title: Text(
          mezmur.primaryTitle,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        subtitle: Text(
          mezmur.sourceAttribution ?? 'Ethiopian Orthodox Tewahedo Mezmur',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}

class _WelcomePanel extends StatelessWidget {
  const _WelcomePanel();
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppTokens.orthodoxGreenDeep, AppTokens.orthodoxGreen],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTokens.warmGold, width: 1.2),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'ሰላም ይሁንልዎ',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppTokens.warmGoldSoft,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'የመዝሙር ጉዞዎን\nይቀጥሉ',
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: Colors.white,
                    height: 1.35,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'Read, discover, and keep your hymns close.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: 13),
                const EthiopianGeometricPattern(height: 12),
              ],
            ),
          ),
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppTokens.warmGoldSoft),
              color: Colors.white.withValues(alpha: .08),
            ),
            child: const Icon(
              Icons.auto_stories_rounded,
              color: AppTokens.warmGoldSoft,
              size: 29,
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyLibraryBanner extends StatelessWidget {
  final VoidCallback onSync;

  const _EmptyLibraryBanner({required this.onSync});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppTokens.spaceLg),
        child: Column(
          children: [
            const Icon(
              Icons.cloud_download_outlined,
              size: 40,
              color: AppTokens.orthodoxGreen,
            ),
            const SizedBox(height: 12),
            Text(
              'Download Mezmur Library for Offline Use',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 6),
            Text(
              'Connect to the internet once to synchronize published Mezmurs to your device.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: onSync,
              icon: const Icon(Icons.sync),
              label: const Text('Synchronize Now'),
            ),
          ],
        ),
      ),
    );
  }
}
