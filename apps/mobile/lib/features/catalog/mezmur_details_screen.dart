import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/providers/app_providers.dart';
import '../../core/theme/app_tokens.dart';
import '../../shared/widgets/manuscript_components.dart';
import 'data/local_mezmur_repository.dart';
import '../reader/mezmur_reader_screen.dart';

class MezmurDetailsScreen extends ConsumerStatefulWidget {
  final String mezmurId;
  const MezmurDetailsScreen({super.key, required this.mezmurId});
  @override
  ConsumerState<MezmurDetailsScreen> createState() =>
      _MezmurDetailsScreenState();
}

class _MezmurDetailsScreenState extends ConsumerState<MezmurDetailsScreen> {
  MezmurFullBundle? _bundle;
  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final value = await ref
        .read(mezmurRepositoryProvider)
        .getMezmurDetail(widget.mezmurId);
    if (mounted) setState(() => _bundle = value);
  }

  @override
  Widget build(BuildContext context) {
    final bundle = _bundle;
    final theme = Theme.of(context);
    if (bundle == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mezmur details'),
        actions: [
          IconButton(
            tooltip: bundle.isFavorite ? 'Remove favorite' : 'Add favorite',
            onPressed: () async {
              await ref
                  .read(mezmurRepositoryProvider)
                  .toggleFavorite(widget.mezmurId);
              await _load();
            },
            icon: Icon(
              bundle.isFavorite ? Icons.favorite : Icons.favorite_border,
              color: bundle.isFavorite ? AppTokens.primaryVermilion : null,
            ),
          ),
          IconButton(
            tooltip: 'More actions',
            onPressed: () => _showActions(context),
            icon: const Icon(Icons.more_vert),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 8, 18, 28),
        children: [
          ManuscriptFrame(
            emphasized: true,
            padding: const EdgeInsets.fromLTRB(22, 22, 22, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: AppTokens.primaryIndigo.withValues(alpha: .1),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(
                        Icons.menu_book_rounded,
                        color: AppTokens.primaryIndigo,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        bundle.category?.nativeName ?? 'መዝሙር',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: AppTokens.primaryVermilion,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    if (bundle.mezmur.isFeatured)
                      const Icon(
                        Icons.auto_awesome,
                        color: AppTokens.primaryGold,
                      ),
                  ],
                ),
                const SizedBox(height: 18),
                Text(
                  bundle.mezmur.primaryTitle,
                  style: theme.textTheme.headlineMedium?.copyWith(
                    color: AppTokens.deepIndigo,
                  ),
                ),
                if (bundle.mezmur.isFeatured) ...[
                  const SizedBox(height: 10),
                  const IlluminatedBadge(label: 'Featured mezmur'),
                ],
                const SizedBox(height: 14),
                const ManuscriptDivider(),
                const SizedBox(height: 14),
                if (bundle.category != null)
                  _MetaRow(
                    icon: Icons.category_outlined,
                    label: bundle.category!.nativeName,
                  ),
                ...bundle.renditions.map(
                  (r) => _MetaRow(
                    icon: Icons.translate_rounded,
                    label:
                        '${r.rendition.languageNativeName} · ${r.rendition.renditionType}',
                  ),
                ),
                ...bundle.artists.map(
                  (a) => _MetaRow(
                    icon: Icons.person_outline,
                    label: a.artistNativeName ?? a.artistName,
                  ),
                ),
                if (bundle.mezmur.sourceAttribution?.isNotEmpty == true)
                  _MetaRow(
                    icon: Icons.menu_book_outlined,
                    label: bundle.mezmur.sourceAttribution!,
                  ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => MezmurReaderScreen(mezmurId: widget.mezmurId),
              ),
            ),
            icon: const Icon(Icons.chrome_reader_mode_outlined),
            label: const Text('Read lyrics'),
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(54),
            ),
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: _addToPlaylist,
            icon: const Icon(Icons.playlist_add),
            label: const Text('Add to playlist'),
            style: OutlinedButton.styleFrom(
              minimumSize: const Size.fromHeight(50),
              foregroundColor: AppTokens.primaryIndigo,
              side: const BorderSide(color: AppTokens.primaryIndigo),
            ),
          ),
          const SizedBox(height: 26),
          Text('Available renditions', style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          if (bundle.renditions.isEmpty)
            const Text('No lyric renditions are available on this device yet.'),
          ...bundle.renditions.asMap().entries.map((entry) {
            final index = entry.key;
            final r = entry.value;
            return Card(
              child: ListTile(
                leading: const Icon(
                  Icons.article_outlined,
                  color: AppTokens.primaryIndigo,
                ),
                title: Text(r.rendition.title),
                subtitle: Text(
                  '${r.rendition.languageNativeName} · ${r.sections.length} sections',
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => MezmurReaderScreen(
                      mezmurId: widget.mezmurId,
                      initialRenditionIndex: index,
                    ),
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Future<void> _addToPlaylist() async {
    final repo = ref.read(mezmurRepositoryProvider);
    final playlists = await repo.getPlaylists();
    if (!mounted) return;
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Add to playlist',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              if (playlists.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(14),
                  child: Text('Create a playlist from your Library first.'),
                ),
              ...playlists.map(
                (p) => ListTile(
                  leading: const Icon(Icons.queue_music),
                  title: Text(p.name),
                  onTap: () async {
                    await repo.addMezmurToPlaylist(p.id, widget.mezmurId);
                    if (context.mounted) Navigator.pop(context);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showActions(BuildContext context) => showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    builder: (context) => SafeArea(
      child: ListTile(
        leading: const Icon(Icons.favorite_border),
        title: const Text('Save to favorites'),
        onTap: () async {
          Navigator.pop(context);
          await ref
              .read(mezmurRepositoryProvider)
              .toggleFavorite(widget.mezmurId);
          await _load();
        },
      ),
    ),
  );
}

class _MetaRow extends StatelessWidget {
  final IconData icon;
  final String label;
  const _MetaRow({required this.icon, required this.label});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Row(
      children: [
        Icon(icon, size: 18, color: AppTokens.primaryTeal),
        const SizedBox(width: 9),
        Expanded(
          child: Text(label, style: Theme.of(context).textTheme.bodyMedium),
        ),
      ],
    ),
  );
}
