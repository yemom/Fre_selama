import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../core/providers/app_providers.dart';
import '../../core/theme/app_tokens.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  int _mezmurCount = 0;

  @override
  void initState() {
    super.initState();
    ref
        .read(mezmurRepositoryProvider)
        .getMezmurCount()
        .then((c) => mounted ? setState(() => _mezmurCount = c) : null);
  }

  @override
  Widget build(BuildContext context) {
    final settings = ref.watch(settingsProvider);
    final sync = ref.watch(syncProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(AppTokens.spaceMd),
        children: [
          ListTile(
            title: const Text('Interface Language'),
            subtitle: Text(settings.languageCode.toUpperCase()),
            trailing: DropdownButton<String>(
              value: settings.languageCode,
              items: const [
                DropdownMenuItem(value: 'am', child: Text('አማርኛ')),
                DropdownMenuItem(value: 'gez', child: Text('ግዕዝ')),
                DropdownMenuItem(value: 'ti', child: Text('ትግርኛ')),
                DropdownMenuItem(value: 'om', child: Text('Afaan Oromoo')),
                DropdownMenuItem(value: 'en', child: Text('English')),
              ],
              onChanged: (v) {
                if (v != null) {
                  ref.read(settingsProvider.notifier).setLanguage(v);
                }
              },
            ),
          ),
          ListTile(
            title: const Text('Theme'),
            subtitle: const Text(
              'Light manuscript, dark manuscript, or follow device',
            ),
            trailing: DropdownButton<ThemeMode>(
              value: settings.themeMode,
              items: const [
                DropdownMenuItem(value: ThemeMode.light, child: Text('Light')),
                DropdownMenuItem(value: ThemeMode.dark, child: Text('Dark')),
                DropdownMenuItem(
                  value: ThemeMode.system,
                  child: Text('System'),
                ),
              ],
              onChanged: (mode) {
                if (mode != null) {
                  ref.read(settingsProvider.notifier).setThemeMode(mode);
                }
              },
            ),
          ),
          ListTile(
            title: const Text('Reading style'),
            subtitle: const Text('Choose the page treatment used for lyrics'),
            trailing: DropdownButton<String>(
              value: settings.readerStyle,
              items: const [
                DropdownMenuItem(value: 'classic', child: Text('Classic')),
                DropdownMenuItem(value: 'parchment', child: Text('Parchment')),
                DropdownMenuItem(value: 'minimal', child: Text('Minimal')),
              ],
              onChanged: (style) {
                if (style != null) {
                  ref.read(settingsProvider.notifier).setReaderStyle(style);
                }
              },
            ),
          ),
          ListTile(
            title: const Text('Reader Font Size'),
            subtitle: Slider(
              min: 14,
              max: 30,
              divisions: 16,
              value: settings.readerFontSize,
              onChanged: (v) =>
                  ref.read(settingsProvider.notifier).setReaderFontSize(v),
            ),
            trailing: Text('${settings.readerFontSize.toInt()} pt'),
          ),
          ListTile(
            title: const Text('Reader line spacing'),
            subtitle: Slider(
              min: 1.4,
              max: 2.2,
              divisions: 8,
              value: settings.readerLineHeight,
              onChanged: (value) => ref
                  .read(settingsProvider.notifier)
                  .setReaderLineHeight(value),
            ),
            trailing: Text(settings.readerLineHeight.toStringAsFixed(2)),
          ),
          const Divider(),
          ListTile(
            title: const Text('Offline Library'),
            subtitle: Text(
              '$_mezmurCount Mezmurs stored locally · Cursor #${sync.cursor}',
            ),
          ),
          ListTile(
            title: const Text('Last Synchronization'),
            subtitle: Text(
              sync.lastSyncedAt != null
                  ? DateFormat.yMMMd().add_jm().format(
                      sync.lastSyncedAt!.toLocal(),
                    )
                  : 'Not synchronized yet',
            ),
            trailing: FilledButton(
              onPressed: () async {
                await ref.read(syncProvider.notifier).syncNow();
                final count = await ref
                    .read(mezmurRepositoryProvider)
                    .getMezmurCount();
                if (mounted) setState(() => _mezmurCount = count);
              },
              child: const Text('Sync Now'),
            ),
          ),
          const Divider(),
          const ListTile(
            title: Text('About ፍሬ ሰላማ (Fre Selama)'),
            subtitle: Text(
              'Ethiopian Orthodox Tewahedo Mezmur & Lyrics Library. '
              'Designed for serene, offline-first spiritual reading.',
            ),
          ),
          const ListTile(
            leading: Icon(Icons.privacy_tip_outlined),
            title: Text('Privacy'),
            subtitle: Text(
              'Your downloaded library, favorites, and playlists are stored on this device.',
            ),
          ),
        ],
      ),
    );
  }
}
