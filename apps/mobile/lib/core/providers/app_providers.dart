import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

import '../../features/catalog/data/local_mezmur_repository.dart';
import '../../features/sync/data/sync_engine.dart';
import '../database/app_database.dart';
import '../database/database_connection.dart';

const String defaultApiBaseUrl = String.fromEnvironment(
  'API_BASE_URL',
  defaultValue: 'http://10.0.2.2:8088/api/v1',
);

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = openPersistentDatabase();
  ref.onDispose(() => db.close());
  return db;
});

final mezmurRepositoryProvider = Provider<LocalMezmurRepository>((ref) {
  return LocalMezmurRepository(ref.watch(appDatabaseProvider));
});

final syncEngineProvider = Provider<SyncEngine>((ref) {
  return SyncEngine(
    db: ref.watch(appDatabaseProvider),
    httpClient: http.Client(),
    baseUrl: defaultApiBaseUrl,
    deviceId: 'fre-selama-mobile-device',
  );
});

class AppSettingsState {
  final ThemeMode themeMode;
  final String languageCode;
  final double readerFontSize;
  final double readerLineHeight;
  final String readerStyle;
  final bool onboardingCompleted;

  const AppSettingsState({
    this.themeMode = ThemeMode.light,
    this.languageCode = 'am',
    this.readerFontSize = 18.0,
    this.readerLineHeight = 1.75,
    this.readerStyle = 'classic',
    this.onboardingCompleted = false,
  });

  AppSettingsState copyWith({
    ThemeMode? themeMode,
    String? languageCode,
    double? readerFontSize,
    double? readerLineHeight,
    String? readerStyle,
    bool? onboardingCompleted,
  }) {
    return AppSettingsState(
      themeMode: themeMode ?? this.themeMode,
      languageCode: languageCode ?? this.languageCode,
      readerFontSize: readerFontSize ?? this.readerFontSize,
      readerLineHeight: readerLineHeight ?? this.readerLineHeight,
      readerStyle: readerStyle ?? this.readerStyle,
      onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
    );
  }
}

class SettingsNotifier extends StateNotifier<AppSettingsState> {
  final LocalMezmurRepository repo;

  SettingsNotifier(this.repo) : super(const AppSettingsState());

  Future<void> load() async {
    final theme = await repo.getSetting('theme_mode');
    final lang = await repo.getSetting('interface_language');
    final font = await repo.getSetting('reader_font_size');
    final lineHeight = await repo.getSetting('reader_line_height');
    final readerStyle = await repo.getSetting('reader_style');
    final onboarded = await repo.getSetting('onboarding_completed');

    state = AppSettingsState(
      themeMode: switch (theme) {
        'dark' => ThemeMode.dark,
        'system' => ThemeMode.system,
        _ => ThemeMode.light,
      },
      languageCode: lang ?? 'am',
      readerFontSize: double.tryParse(font ?? '') ?? 18.0,
      readerLineHeight: double.tryParse(lineHeight ?? '') ?? 1.75,
      readerStyle: readerStyle ?? 'classic',
      onboardingCompleted: onboarded == 'true',
    );
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    state = state.copyWith(themeMode: mode);
    await repo.setSetting('theme_mode', switch (mode) {
      ThemeMode.dark => 'dark',
      ThemeMode.system => 'system',
      ThemeMode.light => 'light',
    });
  }

  Future<void> setLanguage(String code) async {
    state = state.copyWith(languageCode: code);
    await repo.setSetting('interface_language', code);
  }

  Future<void> setReaderFontSize(double size) async {
    final clamped = size.clamp(14.0, 30.0);
    state = state.copyWith(readerFontSize: clamped);
    await repo.setSetting('reader_font_size', clamped.toStringAsFixed(1));
  }

  Future<void> setReaderStyle(String style) async {
    state = state.copyWith(readerStyle: style);
    await repo.setSetting('reader_style', style);
  }

  Future<void> setReaderLineHeight(double value) async {
    final clamped = value.clamp(1.4, 2.2).toDouble();
    state = state.copyWith(readerLineHeight: clamped);
    await repo.setSetting('reader_line_height', clamped.toStringAsFixed(2));
  }

  Future<void> completeOnboarding() async {
    state = state.copyWith(onboardingCompleted: true);
    await repo.setSetting('onboarding_completed', 'true');
  }
}

final settingsProvider =
    StateNotifierProvider<SettingsNotifier, AppSettingsState>((ref) {
      return SettingsNotifier(ref.watch(mezmurRepositoryProvider));
    });

class SyncNotifier extends StateNotifier<SyncStatusSnapshot> {
  final SyncEngine engine;
  final LocalMezmurRepository repo;

  SyncNotifier(this.engine, this.repo)
    : super(
        const SyncStatusSnapshot(
          kind: SyncStatusKind.availableOffline,
          cursor: 0,
        ),
      );

  Future<void> initStatus() async {
    final local = await engine.getLocalSyncState();
    bool isOffline = false;
    try {
      final connectivity = await Connectivity()
          .checkConnectivity()
          .timeout(const Duration(seconds: 2));
      isOffline = connectivity.every((c) => c == ConnectivityResult.none);
    } catch (_) {
      isOffline = true;
    }
    final count = await repo.getMezmurCount();

    state = SyncStatusSnapshot(
      kind: isOffline
          ? SyncStatusKind.offlineMode
          : (count > 0
                ? SyncStatusKind.availableOffline
                : SyncStatusKind.newContentAvailable),
      cursor: local.lastCursor,
      lastSyncedAt: local.lastSyncedAt,
    );
  }

  Future<void> syncNow() async {
    final connectivity = await Connectivity().checkConnectivity();
    if (connectivity.every((c) => c == ConnectivityResult.none)) {
      final local = await engine.getLocalSyncState();
      state = SyncStatusSnapshot(
        kind: SyncStatusKind.offlineMode,
        cursor: local.lastCursor,
        lastSyncedAt: local.lastSyncedAt,
      );
      return;
    }

    await engine.synchronize(
      onProgress: (snapshot) {
        if (mounted) state = snapshot;
      },
    );
  }

  /// Automatically synchronizes new published Mezmurs when the device is online,
  /// without blocking offline-first startup if the server is unreachable.
  Future<void> syncIfOnline() async {
    final connectivity = await Connectivity().checkConnectivity();
    if (connectivity.every((c) => c == ConnectivityResult.none)) {
      return;
    }
    try {
      final hasUpdates = await engine.hasNewContent();
      if (hasUpdates) {
        await syncNow();
      }
    } catch (_) {
      // Offline or server unreachable: keep existing local SQLite library intact.
    }
  }
}

final syncProvider = StateNotifierProvider<SyncNotifier, SyncStatusSnapshot>((
  ref,
) {
  return SyncNotifier(
    ref.watch(syncEngineProvider),
    ref.watch(mezmurRepositoryProvider),
  );
});
