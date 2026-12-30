import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_tokens.dart';
import '../providers/admin_auth_provider.dart';

class _DraftSection {
  String sectionType;
  String textContent;

  _DraftSection({this.sectionType = 'VERSE', this.textContent = ''});
}

class _DraftRendition {
  String languageCode;
  String renditionType;
  String title;
  String subtitle;
  bool verified;
  List<_DraftSection> sections;

  _DraftRendition({
    required this.languageCode,
    this.renditionType = 'ORIGINAL',
    this.title = '',
    this.subtitle = '',
    this.verified = false,
    List<_DraftSection>? sections,
  }) : sections = sections ?? [_DraftSection()];
}

class AdminMezmurEditorScreen extends ConsumerStatefulWidget {
  final Map<String, dynamic>? existingMezmur;

  const AdminMezmurEditorScreen({super.key, this.existingMezmur});

  @override
  ConsumerState<AdminMezmurEditorScreen> createState() =>
      _AdminMezmurEditorScreenState();
}

class _AdminMezmurEditorScreenState
    extends ConsumerState<AdminMezmurEditorScreen> {
  int _step = 0;
  bool _loadingMeta = true;
  bool _saving = false;
  String? _error;

  List<Map<String, dynamic>> _categories = [];
  List<Map<String, dynamic>> _languages = [];
  List<Map<String, dynamic>> _artists = [];
  List<Map<String, dynamic>> _albums = [];

  String _categorySearch = '';
  String? _selectedCategoryId;
  String? _selectedArtistId;
  String? _selectedAlbumId;

  late final TextEditingController _titleCtrl;
  late final TextEditingController _altTitleCtrl;
  late final TextEditingController _slugCtrl;
  late final TextEditingController _descCtrl;
  late final TextEditingController _sourceCtrl;
  bool _canCopyShare = true;
  bool _featured = false;

  late List<_DraftRendition> _renditions;
  int _previewRenditionIdx = 0;
  double _previewFontSize = 18.0;

  static const _sectionTypes = [
    'VERSE',
    'CHORUS',
    'REFRAIN',
    'INTRO',
    'BRIDGE',
    'DOXOLOGY',
    'OUTRO',
    'OTHER',
  ];

  static const _renditionTypes = [
    'ORIGINAL',
    'TRANSLATION',
    'TRANSLITERATION',
  ];

  @override
  void initState() {
    super.initState();
    final m = widget.existingMezmur;
    _titleCtrl = TextEditingController(text: m?['primaryTitle'] as String? ?? '');
    _altTitleCtrl =
        TextEditingController(text: m?['alternativeTitle'] as String? ?? '');
    _slugCtrl = TextEditingController(text: m?['slug'] as String? ?? '');
    _descCtrl = TextEditingController(text: m?['description'] as String? ?? '');
    _sourceCtrl =
        TextEditingController(text: m?['sourceAttribution'] as String? ?? '');
    _canCopyShare = (m?['canCopyShare'] as bool?) ?? true;
    _featured = (m?['featured'] as bool?) ?? false;
    _selectedCategoryId = (m?['category'] as Map<String, dynamic>?)?['id'] as String?;
    _selectedAlbumId = (m?['album'] as Map<String, dynamic>?)?['id'] as String?;
    final existingArtists = (m?['artists'] as List<dynamic>? ?? []);
    if (existingArtists.isNotEmpty) {
      _selectedArtistId =
          (existingArtists.first as Map<String, dynamic>)['artistId'] as String?;
    }

    final existingRenditions = (m?['renditions'] as List<dynamic>? ?? []);
    if (existingRenditions.isNotEmpty) {
      _renditions = existingRenditions.map((raw) {
        final r = raw as Map<String, dynamic>;
        final secs = (r['sections'] as List<dynamic>? ?? []).map((sRaw) {
          final s = sRaw as Map<String, dynamic>;
          return _DraftSection(
            sectionType: (s['sectionType'] as String?) ?? 'VERSE',
            textContent: (s['textContent'] as String?) ?? '',
          );
        }).toList();
        return _DraftRendition(
          languageCode: (r['languageCode'] as String?) ?? 'am',
          renditionType: (r['renditionType'] as String?) ?? 'ORIGINAL',
          title: (r['title'] as String?) ?? '',
          subtitle: (r['subtitle'] as String?) ?? '',
          verified: (r['verified'] as bool?) ?? false,
          sections: secs.isNotEmpty ? secs : [_DraftSection()],
        );
      }).toList();
    } else {
      _renditions = [_DraftRendition(languageCode: 'am')];
    }

    _loadMetadata();
  }

  Future<void> _loadMetadata() async {
    try {
      final api = ref.read(adminApiClientProvider);
      final results = await Future.wait<List<Map<String, dynamic>>>([
        api.listCategories(),
        api.listLanguages(),
        api.listArtists(),
        api.listAlbums(),
      ]);
      if (mounted) {
        setState(() {
          _categories = results[0];
          _languages = results[1];
          _artists = results[2];
          _albums = results[3];
          _loadingMeta = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = e.toString();
          _loadingMeta = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _altTitleCtrl.dispose();
    _slugCtrl.dispose();
    _descCtrl.dispose();
    _sourceCtrl.dispose();
    super.dispose();
  }

  Map<String, dynamic> _buildPayload() {
    final title = _titleCtrl.text.trim();
    final slug = _slugCtrl.text.trim().isNotEmpty
        ? _slugCtrl.text.trim()
        : (title
                .toLowerCase()
                .replaceAll(RegExp(r'[^a-z0-9]+'), '-')
                .replaceAll(RegExp(r'^-|-$'), '')
                .isNotEmpty
            ? title
                .toLowerCase()
                .replaceAll(RegExp(r'[^a-z0-9]+'), '-')
                .replaceAll(RegExp(r'^-|-$'), '')
            : 'mezmur-${DateTime.now().millisecondsSinceEpoch}');

    return {
      'slug': slug,
      'primaryTitle': title,
      'alternativeTitle':
          _altTitleCtrl.text.trim().isEmpty ? null : _altTitleCtrl.text.trim(),
      'description':
          _descCtrl.text.trim().isEmpty ? null : _descCtrl.text.trim(),
      'categoryId': _selectedCategoryId,
      'albumId': _selectedAlbumId,
      'sourceAttribution':
          _sourceCtrl.text.trim().isEmpty ? null : _sourceCtrl.text.trim(),
      'canCopyShare': _canCopyShare,
      'featured': _featured,
      'artists': _selectedArtistId != null
          ? [
              {'artistId': _selectedArtistId, 'roleLabel': 'ZEMARI'}
            ]
          : [],
      'renditions': _renditions
          .map((r) => {
                'languageCode': r.languageCode,
                'renditionType': r.renditionType,
                'title': r.title.trim().isNotEmpty ? r.title.trim() : title,
                'subtitle': r.subtitle.trim().isEmpty ? null : r.subtitle.trim(),
                'verified': r.verified,
                'sections': List.generate(r.sections.length, (i) {
                  return {
                    'sectionNumber': i + 1,
                    'sectionType': r.sections[i].sectionType,
                    'textContent': r.sections[i].textContent,
                    'displayOrder': i + 1,
                  };
                }),
              })
          .toList(),
    };
  }

  Future<void> _save({bool submitForReview = false}) async {
    if (_titleCtrl.text.trim().isEmpty) {
      setState(() => _error = 'Primary title is required.');
      return;
    }
    final hasEmptySection = _renditions.any(
      (r) => r.sections.any((s) => s.textContent.trim().isEmpty),
    );
    if (hasEmptySection) {
      setState(() => _error = 'Every lyric section must have text.');
      return;
    }

    setState(() {
      _saving = true;
      _error = null;
    });

    try {
      final api = ref.read(adminApiClientProvider);
      final payload = _buildPayload();
      final saved = widget.existingMezmur == null
          ? await api.createMezmur(payload)
          : await api.updateMezmur(
              widget.existingMezmur!['id'] as String, payload);

      if (submitForReview) {
        await api.submitForReview(saved['id'] as String);
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(submitForReview
                ? 'Mezmur saved and submitted for review'
                : 'Draft saved'),
          ),
        );
        Navigator.of(context).pop(true);
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = 'Unable to save to server (internet required): $e';
          _saving = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.existingMezmur == null
            ? 'Add New Mezmur'
            : 'Edit Mezmur Draft'),
      ),
      body: _loadingMeta
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                if (_error != null)
                  Container(
                    width: double.infinity,
                    color: AppTokens.brandOrthodoxRed.withValues(alpha: 0.1),
                    padding: const EdgeInsets.all(12),
                    child: Text(
                      _error!,
                      style: const TextStyle(
                        color: AppTokens.brandDarkRed,
                        fontSize: 13,
                      ),
                    ),
                  ),
                Expanded(
                  child: Stepper(
                    type: StepperType.horizontal,
                    currentStep: _step,
                    onStepTapped: (i) => setState(() => _step = i),
                    onStepContinue: () {
                      if (_step < 4) setState(() => _step += 1);
                    },
                    onStepCancel: () {
                      if (_step > 0) setState(() => _step -= 1);
                    },
                    controlsBuilder: (context, details) => const SizedBox.shrink(),
                    steps: [
                      Step(
                        title: const Text('Category'),
                        isActive: _step >= 0,
                        content: _buildCategoryStep(),
                      ),
                      Step(
                        title: const Text('Info'),
                        isActive: _step >= 1,
                        content: _buildInfoStep(),
                      ),
                      Step(
                        title: const Text('Lyrics'),
                        isActive: _step >= 2,
                        content: _buildLyricsStep(),
                      ),
                      Step(
                        title: const Text('Preview'),
                        isActive: _step >= 3,
                        content: _buildPreviewStep(),
                      ),
                      Step(
                        title: const Text('Save'),
                        isActive: _step >= 4,
                        content: _buildSubmitStep(),
                      ),
                    ],
                  ),
                ),
                // Sticky bottom navigation + save actions
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surface,
                    border: Border(
                      top: BorderSide(color: Theme.of(context).dividerColor),
                    ),
                  ),
                  child: Row(
                    children: [
                      if (_step > 0)
                        OutlinedButton(
                          onPressed: () => setState(() => _step -= 1),
                          child: const Text('Back'),
                        ),
                      const Spacer(),
                      if (_step < 4)
                        FilledButton(
                          style: FilledButton.styleFrom(
                            backgroundColor: AppTokens.brandBurgundy,
                            foregroundColor: AppTokens.brandIvory,
                          ),
                          onPressed: () => setState(() => _step += 1),
                          child: const Text('Next'),
                        ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildCategoryStep() {
    final filtered = _categorySearch.trim().isEmpty
        ? _categories
        : _categories.where((c) {
            final q = _categorySearch.toLowerCase();
            return (c['name'] as String).toLowerCase().contains(q) ||
                (c['nativeName'] as String).toLowerCase().contains(q);
          }).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          decoration: const InputDecoration(
            prefixIcon: Icon(Icons.search),
            hintText: 'Search categories...',
            border: OutlineInputBorder(),
          ),
          onChanged: (v) => setState(() => _categorySearch = v),
        ),
        const SizedBox(height: 12),
        ...filtered.map((c) {
          final id = c['id'] as String;
          final selected = _selectedCategoryId == id;
          return Card(
            color: selected
                ? AppTokens.brandBurgundy.withValues(alpha: 0.08)
                : null,
            child: ListTile(
              title: Text('${c['nativeName']} (${c['name']})'),
              trailing: selected
                  ? const Icon(Icons.check_circle,
                      color: AppTokens.brandBurgundy)
                  : const Icon(Icons.radio_button_unchecked),
              onTap: () => setState(() => _selectedCategoryId = id),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildInfoStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: _titleCtrl,
          decoration: const InputDecoration(
            labelText: 'Mezmur Primary Title *',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _altTitleCtrl,
          decoration: const InputDecoration(
            labelText: 'Alternative Title (optional)',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _slugCtrl,
          decoration: const InputDecoration(
            labelText: 'URL Slug (auto-generated if blank)',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _descCtrl,
          maxLines: 2,
          decoration: const InputDecoration(
            labelText: 'Description / Liturgical Context',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 12),
        DropdownButtonFormField<String?>(
          initialValue: _selectedArtistId,
          decoration: const InputDecoration(
            labelText: 'Zemari / Artist (optional)',
            border: OutlineInputBorder(),
          ),
          items: [
            const DropdownMenuItem<String?>(value: null, child: Text('None')),
            ..._artists.map((a) => DropdownMenuItem<String?>(
                  value: a['id'] as String,
                  child: Text((a['nativeName'] as String?) ?? a['name'] as String),
                )),
          ],
          onChanged: (v) => setState(() => _selectedArtistId = v),
        ),
        const SizedBox(height: 12),
        DropdownButtonFormField<String?>(
          initialValue: _selectedAlbumId,
          decoration: const InputDecoration(
            labelText: 'Album (optional)',
            border: OutlineInputBorder(),
          ),
          items: [
            const DropdownMenuItem<String?>(value: null, child: Text('None')),
            ..._albums.map((a) => DropdownMenuItem<String?>(
                  value: a['id'] as String,
                  child: Text(a['title'] as String),
                )),
          ],
          onChanged: (v) => setState(() => _selectedAlbumId = v),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _sourceCtrl,
          decoration: const InputDecoration(
            labelText: 'Attribution / Source',
            border: OutlineInputBorder(),
          ),
        ),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text('Allow Copy & Share in Reader'),
          value: _canCopyShare,
          onChanged: (v) => setState(() => _canCopyShare = v),
        ),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text('Featured Mezmur'),
          value: _featured,
          onChanged: (v) => setState(() => _featured = v),
        ),
      ],
    );
  }

  Widget _buildLyricsStep() {
    final langCodes = _languages.isNotEmpty
        ? _languages.map((l) => l['code'] as String).toList()
        : ['gez', 'am', 'ti', 'om', 'en'];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Language Renditions',
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
            TextButton.icon(
              onPressed: () {
                setState(() {
                  _renditions.add(_DraftRendition(
                    languageCode: 'en',
                    renditionType: 'TRANSLATION',
                    title: _titleCtrl.text,
                  ));
                });
              },
              icon: const Icon(Icons.add),
              label: const Text('Add Language'),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ...List.generate(_renditions.length, (rIdx) {
          final r = _renditions[rIdx];
          return Card(
            margin: const EdgeInsets.only(bottom: 14),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          initialValue: langCodes.contains(r.languageCode)
                              ? r.languageCode
                              : langCodes.first,
                          decoration: const InputDecoration(
                            labelText: 'Language',
                            border: OutlineInputBorder(),
                            isDense: true,
                          ),
                          items: langCodes
                              .map((c) => DropdownMenuItem(
                                    value: c,
                                    child: Text(c.toUpperCase()),
                                  ))
                              .toList(),
                          onChanged: (v) {
                            if (v != null) setState(() => r.languageCode = v);
                          },
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          initialValue: r.renditionType,
                          decoration: const InputDecoration(
                            labelText: 'Rendition Type',
                            border: OutlineInputBorder(),
                            isDense: true,
                          ),
                          items: _renditionTypes
                              .map((t) => DropdownMenuItem(
                                    value: t,
                                    child: Text(t),
                                  ))
                              .toList(),
                          onChanged: (v) {
                            if (v != null) setState(() => r.renditionType = v);
                          },
                        ),
                      ),
                      if (_renditions.length > 1)
                        IconButton(
                          icon: const Icon(Icons.delete_outline,
                              color: AppTokens.brandOrthodoxRed),
                          onPressed: () =>
                              setState(() => _renditions.removeAt(rIdx)),
                        ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    initialValue: r.title,
                    decoration: const InputDecoration(
                      labelText: 'Title in this language',
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                    onChanged: (v) => r.title = v,
                  ),
                  const SizedBox(height: 10),
                  ...List.generate(r.sections.length, (sIdx) {
                    final sec = r.sections[sIdx];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppTokens.brandIvory,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: AppTokens.brandWarmGold),
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Text('Section ${sIdx + 1}',
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w600)),
                              const SizedBox(width: 8),
                              Expanded(
                                child: DropdownButton<String>(
                                  value: sec.sectionType,
                                  isExpanded: true,
                                  items: _sectionTypes
                                      .map((t) => DropdownMenuItem(
                                          value: t, child: Text(t)))
                                      .toList(),
                                  onChanged: (v) {
                                    if (v != null) {
                                      setState(() => sec.sectionType = v);
                                    }
                                  },
                                ),
                              ),
                              if (sIdx > 0)
                                IconButton(
                                  icon: const Icon(Icons.arrow_upward, size: 18),
                                  onPressed: () {
                                    setState(() {
                                      final item = r.sections.removeAt(sIdx);
                                      r.sections.insert(sIdx - 1, item);
                                    });
                                  },
                                ),
                              if (r.sections.length > 1)
                                IconButton(
                                  icon: const Icon(Icons.close, size: 18),
                                  onPressed: () =>
                                      setState(() => r.sections.removeAt(sIdx)),
                                ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          TextFormField(
                            initialValue: sec.textContent,
                            maxLines: 5,
                            minLines: 3,
                            decoration: const InputDecoration(
                              hintText: 'Enter original Unicode lyrics...',
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(),
                            ),
                            onChanged: (v) => sec.textContent = v,
                          ),
                        ],
                      ),
                    );
                  }),
                  TextButton.icon(
                    onPressed: () =>
                        setState(() => r.sections.add(_DraftSection())),
                    icon: const Icon(Icons.add),
                    label: const Text('Add Lyric Section'),
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildPreviewStep() {
    final safeIdx =
        _previewRenditionIdx < _renditions.length ? _previewRenditionIdx : 0;
    final r = _renditions[safeIdx];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        image: const DecorationImage(
          image: AssetImage('assets/images/reader_manuscript.png'),
          fit: BoxFit.cover,
        ),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTokens.brandWarmGold, width: 1.5),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: AppTokens.brandIvory.withValues(alpha: 0.88),
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    r.title.isNotEmpty ? r.title : _titleCtrl.text,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: AppTokens.brandBurgundy,
                        ),
                  ),
                  Text('${_previewFontSize.toInt()} pt'),
                ],
              ),
              Slider(
                min: 14,
                max: 28,
                value: _previewFontSize,
                onChanged: (v) => setState(() => _previewFontSize = v),
              ),
              if (_renditions.length > 1)
                Wrap(
                  spacing: 6,
                  children: List.generate(_renditions.length, (i) {
                    return ChoiceChip(
                      label: Text(_renditions[i].languageCode.toUpperCase()),
                      selected: i == safeIdx,
                      onSelected: (_) =>
                          setState(() => _previewRenditionIdx = i),
                    );
                  }),
                ),
              const SizedBox(height: 12),
              ...List.generate(r.sections.length, (i) {
                final sec = r.sections[i];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${sec.sectionType} ${i + 1}',
                        style: const TextStyle(
                          color: AppTokens.brandWarmGold,
                          fontWeight: FontWeight.w700,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        sec.textContent,
                        style: TextStyle(
                          fontSize: _previewFontSize,
                          height: 1.75,
                          color: AppTokens.brandDarkInk,
                          fontFamilyFallback: AppTokens.ethiopicFallbackFonts,
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSubmitStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text(
          'Review your Mezmur details and choose an action. '
          'Publishing requires review approval and server confirmation.',
        ),
        const SizedBox(height: 16),
        FilledButton.icon(
          style: FilledButton.styleFrom(
            backgroundColor: AppTokens.brandDeepForestGreen,
            foregroundColor: AppTokens.brandIvory,
            padding: const EdgeInsets.symmetric(vertical: 14),
          ),
          onPressed: _saving ? null : () => _save(submitForReview: false),
          icon: const Icon(Icons.save_outlined),
          label: const Text('Save Draft'),
        ),
        const SizedBox(height: 10),
        FilledButton.icon(
          style: FilledButton.styleFrom(
            backgroundColor: AppTokens.brandBurgundy,
            foregroundColor: AppTokens.brandIvory,
            padding: const EdgeInsets.symmetric(vertical: 14),
          ),
          onPressed: _saving ? null : () => _save(submitForReview: true),
          icon: const Icon(Icons.send_outlined),
          label: const Text('Save & Submit for Review'),
        ),
        const SizedBox(height: 10),
        OutlinedButton(
          onPressed: _saving ? null : () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
      ],
    );
  }
}
