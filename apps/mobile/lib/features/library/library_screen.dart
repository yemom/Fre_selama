import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/database/app_database.dart';
import '../../core/localization/app_strings.dart';
import '../../core/providers/app_providers.dart';
import '../../core/theme/app_tokens.dart';
import '../../shared/widgets/manuscript_components.dart';
import '../catalog/mezmur_details_screen.dart';
import '../favorites/favorites_screen.dart';
import '../reader/mezmur_reader_screen.dart';
import '../sync/data/sync_engine.dart';

class LibraryScreen extends ConsumerStatefulWidget {
  const LibraryScreen({super.key});

  @override
  ConsumerState<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends ConsumerState<LibraryScreen> {
  List<Playlist> _playlists = [];
  List<Mezmur> _recent = [];
  List<Mezmur> _favorites = [];
  List<Mezmur> _allMezmurs = [];
  int _downloadedCount = 0;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final repo = ref.read(mezmurRepositoryProvider);
    final list = await repo.getPlaylists();
    final recent = await repo.getRecentlyRead(limit: 5);
    final favorites = await repo.getFavoriteMezmurs();
    final allMezmurs = await repo.getRecentMezmurs(limit: 500);
    final count = await repo.getMezmurCount();
    if (mounted) {
      setState(() {
        _playlists = list;
        _recent = recent;
        _favorites = favorites;
        _allMezmurs = allMezmurs;
        _downloadedCount = count;
      });
    }
  }

  Future<void> _createPlaylistDialog() async {
    final ctrl = TextEditingController();
    final created = await showDialog<String>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('New Playlist'),
        content: TextField(
          controller: ctrl,
          autofocus: true,
          decoration: const InputDecoration(hintText: 'Playlist name'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, ctrl.text),
            child: const Text('Create'),
          ),
        ],
      ),
    );
    if (created != null && created.trim().isNotEmpty) {
      await ref.read(mezmurRepositoryProvider).createPlaylist(created);
      await _load();
    }
  }

  Future<void> _renamePlaylist(Playlist playlist) async {
    final controller = TextEditingController(text: playlist.name);
    final name = await showDialog<String>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Rename playlist'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(labelText: 'Playlist name'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, controller.text.trim()),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    if (name != null && name.isNotEmpty) {
      await ref
          .read(mezmurRepositoryProvider)
          .renamePlaylist(playlist.id, name);
      await _load();
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<SyncStatusSnapshot>(syncProvider, (prev, next) {
      if (next.kind == SyncStatusKind.syncCompleted &&
          prev?.kind != SyncStatusKind.syncCompleted) {
        _load();
      }
    });
    final strings = AppStrings(ref.watch(settingsProvider).languageCode);

    return Scaffold(
      appBar: AppBar(
        title: Text(strings.navLibrary),
        actions: [
          IconButton(
            icon: const Icon(Icons.sync),
            tooltip: strings.syncNow,
            onPressed: () async {
              await ref.read(syncProvider.notifier).syncNow();
              await _load();
            },
          ),
          IconButton(
            icon: const Icon(Icons.add),
            tooltip: 'Create Playlist',
            onPressed: _createPlaylistDialog,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppTokens.spaceMd),
        children: [
          ManuscriptFrame(
            emphasized: true,
            child: Row(
              children: [
                const Icon(
                  Icons.offline_pin_outlined,
                  color: AppTokens.primaryTeal,
                  size: 28,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Available on this device',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      Text(
                        '$_downloadedCount mezmur ready for offline reading',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          if (_recent.isNotEmpty) ...[
            const SizedBox(height: 22),
            const ManuscriptSectionTitle('Recently read'),
            ..._recent.map((m) => _collectionTile(m, Icons.history_rounded)),
          ],
          if (_favorites.isNotEmpty) ...[
            const SizedBox(height: 18),
            ManuscriptSectionTitle(
              'Favorites',
              actionLabel: 'See all',
              onAction: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const FavoritesScreen()),
              ),
            ),
            ..._favorites
                .take(4)
                .map((m) => _collectionTile(m, Icons.favorite_border_rounded)),
          ],
          const SizedBox(height: 18),
          ManuscriptSectionTitle(
            'Mezmur Library (${_allMezmurs.length})',
            actionLabel: strings.syncNow,
            onAction: () async {
              await ref.read(syncProvider.notifier).syncNow();
              await _load();
            },
          ),
          if (_allMezmurs.isEmpty)
            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.cloud_download_outlined,
                  color: AppTokens.primaryIndigo,
                ),
                title: const Text('No Mezmurs downloaded yet'),
                subtitle: const Text(
                  'Tap Sync Now while online to download all published Mezmurs.',
                ),
                trailing: const Icon(Icons.sync),
                onTap: () async {
                  await ref.read(syncProvider.notifier).syncNow();
                  await _load();
                },
              ),
            )
          else
            ..._allMezmurs.map(
              (m) => _collectionTile(m, Icons.menu_book_outlined),
            ),
          const SizedBox(height: 18),
          ManuscriptSectionTitle(
            'Playlists',
            actionLabel: 'Create',
            onAction: _createPlaylistDialog,
          ),
          if (_playlists.isEmpty)
            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.library_add_outlined,
                  color: AppTokens.primaryIndigo,
                ),
                title: const Text('Create a personal collection'),
                subtitle: const Text(
                  'Keep related mezmur together, available offline.',
                ),
                trailing: const Icon(Icons.add),
                onTap: _createPlaylistDialog,
              ),
            )
          else
            ..._playlists.map(
              (p) => Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: const Icon(
                    Icons.queue_music_rounded,
                    color: AppTokens.primaryIndigo,
                  ),
                  title: Text(p.name),
                  subtitle: const Text('Personal mezmur collection'),
                  trailing: PopupMenuButton<String>(
                    onSelected: (action) async {
                      if (action == 'rename') await _renamePlaylist(p);
                      if (action == 'delete') {
                        await ref
                            .read(mezmurRepositoryProvider)
                            .deletePlaylist(p.id);
                        await _load();
                      }
                    },
                    itemBuilder: (_) => const [
                      PopupMenuItem(value: 'rename', child: Text('Rename')),
                      PopupMenuItem(
                        value: 'delete',
                        child: Text('Delete playlist'),
                      ),
                    ],
                  ),
                  onTap: () => Navigator.of(context)
                      .push(
                        MaterialPageRoute(
                          builder: (_) => PlaylistDetailScreen(playlist: p),
                        ),
                      )
                      .then((_) => _load()),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _collectionTile(Mezmur mezmur, IconData icon) => Card(
    margin: const EdgeInsets.only(bottom: 7),
    child: ListTile(
      leading: Icon(icon, color: AppTokens.primaryIndigo),
      title: Text(mezmur.primaryTitle),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => Navigator.of(context)
          .push(
            MaterialPageRoute(
              builder: (_) => MezmurDetailsScreen(mezmurId: mezmur.id),
            ),
          )
          .then((_) => _load()),
    ),
  );
}

class PlaylistDetailScreen extends ConsumerStatefulWidget {
  final Playlist playlist;

  const PlaylistDetailScreen({super.key, required this.playlist});

  @override
  ConsumerState<PlaylistDetailScreen> createState() =>
      _PlaylistDetailScreenState();
}

class _PlaylistDetailScreenState extends ConsumerState<PlaylistDetailScreen> {
  List<Mezmur> _items = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final list = await ref
        .read(mezmurRepositoryProvider)
        .getPlaylistMezmurs(widget.playlist.id);
    if (mounted) setState(() => _items = list);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.playlist.name)),
      body: _items.isEmpty
          ? const Center(child: Text('This playlist has no Mezmurs yet.'))
          : ReorderableListView.builder(
              padding: const EdgeInsets.all(AppTokens.spaceMd),
              itemCount: _items.length,
              onReorderItem: (oldIndex, newIndex) async {
                setState(() {
                  final item = _items.removeAt(oldIndex);
                  _items.insert(newIndex, item);
                });
                await ref
                    .read(mezmurRepositoryProvider)
                    .reorderPlaylistItems(
                      widget.playlist.id,
                      _items.map((e) => e.id).toList(),
                    );
              },
              itemBuilder: (context, index) {
                final m = _items[index];
                return Card(
                  key: ValueKey(m.id),
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: const Icon(Icons.drag_handle),
                    title: Text(m.primaryTitle),
                    trailing: IconButton(
                      icon: const Icon(Icons.remove_circle_outline),
                      onPressed: () async {
                        await ref
                            .read(mezmurRepositoryProvider)
                            .removeMezmurFromPlaylist(widget.playlist.id, m.id);
                        await _load();
                      },
                    ),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => MezmurReaderScreen(
                            mezmurId: m.id,
                            queueIds: _items.map((e) => e.id).toList(),
                            initialIndex: index,
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}
