import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/providers/app_providers.dart';
import '../../core/theme/app_tokens.dart';
import '../catalog/data/local_mezmur_repository.dart';

class MezmurReaderScreen extends ConsumerStatefulWidget {
  final String mezmurId;
  final List<String> queueIds;
  final int initialIndex;
  final int initialRenditionIndex;

  const MezmurReaderScreen({
    super.key,
    required this.mezmurId,
    this.queueIds = const [],
    this.initialIndex = 0,
    this.initialRenditionIndex = 0,
  });

  @override
  ConsumerState<MezmurReaderScreen> createState() => _MezmurReaderScreenState();
}

class _MezmurReaderScreenState extends ConsumerState<MezmurReaderScreen> {
  late String _currentId;
  late int _queueIndex;
  MezmurFullBundle? _bundle;
  int _selectedRenditionIdx = 0;

  @override
  void initState() {
    super.initState();
    _currentId = widget.mezmurId;
    _queueIndex = widget.initialIndex;
    _loadBundle();
  }

  Future<void> _loadBundle() async {
    final repo = ref.read(mezmurRepositoryProvider);
    final bundle = await repo.getMezmurDetail(_currentId);
    if (bundle != null) {
      await repo.recordReadingHistory(_currentId);
    }
    if (!mounted) return;
    setState(() {
      _bundle = bundle;
      _selectedRenditionIdx = bundle == null || bundle.renditions.isEmpty
          ? 0
          : widget.initialRenditionIndex
                .clamp(0, bundle.renditions.length - 1)
                .toInt();
    });
  }

  @override
  Widget build(BuildContext context) {
    final settings = ref.watch(settingsProvider);
    final theme = Theme.of(context);
    final bundle = _bundle;

    if (bundle == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final renditions = bundle.renditions;
    final currentRendition = renditions.isNotEmpty
        ? renditions[_selectedRenditionIdx]
        : null;
    final isMinimal = settings.readerStyle == 'minimal';

    return Scaffold(
      appBar: AppBar(
        title: Text(
          currentRendition?.rendition.title ?? bundle.mezmur.primaryTitle,
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          IconButton(
            tooltip: 'Toggle Favorite',
            icon: Icon(
              bundle.isFavorite ? Icons.favorite : Icons.favorite_border,
              color: bundle.isFavorite ? AppTokens.traditionalBurgundy : null,
            ),
            onPressed: () async {
              await ref
                  .read(mezmurRepositoryProvider)
                  .toggleFavorite(bundle.mezmur.id);
              await _loadBundle();
            },
          ),
          IconButton(
            tooltip: 'Add to Playlist',
            icon: const Icon(Icons.playlist_add),
            onPressed: () => _showAddToPlaylistSheet(bundle.mezmur.id),
          ),
          IconButton(
            tooltip: 'Reading Appearance',
            icon: const Icon(Icons.text_fields),
            onPressed: () => _showAppearanceSheet(settings),
          ),
          if (bundle.mezmur.canCopyShare && currentRendition != null)
            IconButton(
              tooltip: 'Copy Lyrics',
              icon: const Icon(Icons.copy_outlined),
              onPressed: () {
                final text = currentRendition.sections
                    .map((s) => s.textContent)
                    .join('\n\n');
                Clipboard.setData(
                  ClipboardData(
                    text: '${currentRendition.rendition.title}\n\n$text',
                  ),
                );
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(const SnackBar(content: Text('Lyrics copied')));
              },
            ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              margin: EdgeInsets.fromLTRB(
                isMinimal ? 0 : 12,
                4,
                isMinimal ? 0 : 12,
                10,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(isMinimal ? 0 : 18),
                border: isMinimal
                    ? null
                    : Border.all(color: AppTokens.warmGold, width: 1.4),
                image: settings.readerStyle == 'classic'
                    ? const DecorationImage(
                        image: AssetImage(
                          'assets/images/reader_manuscript.png',
                        ),
                        fit: BoxFit.cover,
                      )
                    : null,
              ),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(isMinimal ? 0 : 18),
                  color: theme.brightness == Brightness.dark
                      ? AppTokens.darkBackground.withValues(alpha: .91)
                      : AppTokens.lightBackground.withValues(
                          alpha: settings.readerStyle == 'classic' ? .88 : .98,
                        ),
                ),
                child: ListView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppTokens.spaceLg,
                    vertical: AppTokens.spaceMd,
                  ),
                  children: [
                    // Category & Artist attribution
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: [
                        if (bundle.category != null)
                          Chip(
                            label: Text(bundle.category!.nativeName),
                            visualDensity: VisualDensity.compact,
                          ),
                        ...bundle.artists.map(
                          (a) => Chip(
                            avatar: const Icon(Icons.person_outline, size: 16),
                            label: Text(a.artistNativeName ?? a.artistName),
                            visualDensity: VisualDensity.compact,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: AppTokens.spaceSm),

                    // Separate language rendition selector
                    if (renditions.length > 1)
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: List.generate(renditions.length, (i) {
                            final r = renditions[i].rendition;
                            return Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: ChoiceChip(
                                label: Text(
                                  '${r.languageNativeName} (${r.renditionType})',
                                ),
                                selected: i == _selectedRenditionIdx,
                                onSelected: (_) =>
                                    setState(() => _selectedRenditionIdx = i),
                              ),
                            );
                          }),
                        ),
                      ),

                    const SizedBox(height: AppTokens.spaceLg),

                    if (currentRendition == null)
                      const Text('No lyric sections available.')
                    else
                      ...currentRendition.sections.map(
                        (section) => Padding(
                          padding: const EdgeInsets.only(
                            bottom: AppTokens.spaceLg,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${section.sectionType} ${section.sectionNumber}',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: AppTokens.warmGold,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 1.0,
                                ),
                              ),
                              const SizedBox(height: 6),
                              SelectableText(
                                section.textContent,
                                style: TextStyle(
                                  fontSize: settings.readerFontSize,
                                  height: settings.readerLineHeight,
                                  color: theme.textTheme.bodyLarge?.color,
                                  fontFamilyFallback:
                                      AppTokens.ethiopicReadingFallbackFonts,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                    if (bundle.mezmur.sourceAttribution != null) ...[
                      const Divider(),
                      const SizedBox(height: 8),
                      Text(
                        'Source: ${bundle.mezmur.sourceAttribution}',
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),

          // Previous / Next navigation bar
          if (widget.queueIds.length > 1)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: theme.colorScheme.surface,
                border: Border(top: BorderSide(color: theme.dividerColor)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton.icon(
                    onPressed: _queueIndex > 0
                        ? () {
                            setState(() {
                              _queueIndex -= 1;
                              _currentId = widget.queueIds[_queueIndex];
                            });
                            _loadBundle();
                          }
                        : null,
                    icon: const Icon(Icons.chevron_left),
                    label: const Text('Previous'),
                  ),
                  Text(
                    '${_queueIndex + 1} / ${widget.queueIds.length}',
                    style: theme.textTheme.bodySmall,
                  ),
                  TextButton.icon(
                    onPressed: _queueIndex < widget.queueIds.length - 1
                        ? () {
                            setState(() {
                              _queueIndex += 1;
                              _currentId = widget.queueIds[_queueIndex];
                            });
                            _loadBundle();
                          }
                        : null,
                    icon: const Icon(Icons.chevron_right),
                    label: const Text('Next'),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  void _showAppearanceSheet(AppSettingsState settings) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => Consumer(
        builder: (context, ref, _) {
          final current = ref.watch(settingsProvider);
          return Padding(
            padding: const EdgeInsets.all(AppTokens.spaceLg),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Reading Appearance',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Font Size'),
                      Text('${current.readerFontSize.toInt()} pt'),
                    ],
                  ),
                  Slider(
                    min: 14,
                    max: 30,
                    divisions: 16,
                    value: current.readerFontSize,
                    onChanged: (v) => ref
                        .read(settingsProvider.notifier)
                        .setReaderFontSize(v),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Line spacing'),
                      Text(current.readerLineHeight.toStringAsFixed(2)),
                    ],
                  ),
                  Slider(
                    min: 1.4,
                    max: 2.2,
                    divisions: 8,
                    value: current.readerLineHeight,
                    onChanged: (value) => ref
                        .read(settingsProvider.notifier)
                        .setReaderLineHeight(value),
                  ),
                  DropdownButtonFormField<String>(
                    key: ValueKey(current.readerStyle),
                    initialValue: current.readerStyle,
                    decoration: const InputDecoration(
                      labelText: 'Reading style',
                    ),
                    items: const [
                      DropdownMenuItem(
                        value: 'classic',
                        child: Text('Classic manuscript'),
                      ),
                      DropdownMenuItem(
                        value: 'parchment',
                        child: Text('Clean parchment'),
                      ),
                      DropdownMenuItem(
                        value: 'minimal',
                        child: Text('Minimal reading'),
                      ),
                    ],
                    onChanged: (value) {
                      if (value != null) {
                        ref
                            .read(settingsProvider.notifier)
                            .setReaderStyle(value);
                      }
                    },
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<ThemeMode>(
                    key: ValueKey(current.themeMode),
                    initialValue: current.themeMode,
                    decoration: const InputDecoration(labelText: 'App theme'),
                    items: const [
                      DropdownMenuItem(
                        value: ThemeMode.light,
                        child: Text('Light manuscript'),
                      ),
                      DropdownMenuItem(
                        value: ThemeMode.dark,
                        child: Text('Dark manuscript'),
                      ),
                      DropdownMenuItem(
                        value: ThemeMode.system,
                        child: Text('Follow system'),
                      ),
                    ],
                    onChanged: (value) {
                      if (value != null) {
                        ref.read(settingsProvider.notifier).setThemeMode(value);
                      }
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> _showAddToPlaylistSheet(String mezmurId) async {
    final repo = ref.read(mezmurRepositoryProvider);
    final playlists = await repo.getPlaylists();
    if (!mounted) return;
    showModalBottomSheet(
      context: context,
      builder: (_) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppTokens.spaceMd),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Add to Playlist',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              if (playlists.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('No playlists yet. Create one in Library tab.'),
                )
              else
                ...playlists.map(
                  (p) => ListTile(
                    leading: const Icon(Icons.queue_music),
                    title: Text(p.name),
                    onTap: () async {
                      await repo.addMezmurToPlaylist(p.id, mezmurId);
                      if (mounted) {
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Added to ${p.name}')),
                        );
                      }
                    },
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
