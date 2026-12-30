import 'package:flutter/material.dart';

import '../../core/theme/app_tokens.dart';
import '../../features/sync/data/sync_engine.dart';
import 'manuscript_components.dart';

class ParchmentBackground extends StatelessWidget {
  final Widget child;
  const ParchmentBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: child,
    );
  }
}

class GoldDivider extends StatelessWidget {
  const GoldDivider({super.key});

  @override
  Widget build(BuildContext context) => const ManuscriptDivider();
}

class OfflineStatusIndicator extends StatelessWidget {
  final SyncStatusKind status;
  const OfflineStatusIndicator({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final (label, icon, color) = switch (status) {
      SyncStatusKind.offlineMode => (
        'Offline',
        Icons.cloud_off,
        AppTokens.primaryVermilion,
      ),
      SyncStatusKind.checkingForUpdates => (
        'Checking...',
        Icons.sync,
        AppTokens.primaryGold,
      ),
      SyncStatusKind.downloadingUpdates => (
        'Synchronizing...',
        Icons.cloud_download,
        AppTokens.primaryGold,
      ),
      SyncStatusKind.syncCompleted => (
        'Up to date',
        Icons.cloud_done,
        AppTokens.primaryTeal,
      ),
      SyncStatusKind.syncFailed => (
        'Sync failed',
        Icons.error_outline,
        AppTokens.primaryVermilion,
      ),
      SyncStatusKind.newContentAvailable => (
        'Update available',
        Icons.new_releases_outlined,
        AppTokens.primaryGold,
      ),
      SyncStatusKind.availableOffline => (
        'Available offline',
        Icons.offline_pin_outlined,
        AppTokens.primaryTeal,
      ),
    };

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: color),
        const SizedBox(width: 4),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(color: color),
        ),
      ],
    );
  }
}

class EmptyStateWidget extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget? action;

  const EmptyStateWidget({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.action,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppTokens.spaceLg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 44, color: theme.colorScheme.primary),
            const SizedBox(height: 12),
            Text(
              title,
              style: theme.textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            if (subtitle != null) ...[
              const SizedBox(height: 6),
              Text(
                subtitle!,
                style: theme.textTheme.bodySmall,
                textAlign: TextAlign.center,
              ),
            ],
            if (action != null) ...[const SizedBox(height: 16), action!],
          ],
        ),
      ),
    );
  }
}

class LoadingStateWidget extends StatelessWidget {
  final String? message;
  const LoadingStateWidget({super.key, this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CircularProgressIndicator(),
          if (message != null) ...[
            const SizedBox(height: 12),
            Text(message!, style: Theme.of(context).textTheme.bodySmall),
          ],
        ],
      ),
    );
  }
}
