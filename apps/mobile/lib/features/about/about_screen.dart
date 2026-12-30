import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/theme/app_tokens.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  static const MethodChannel _urlChannel =
      MethodChannel('org.freselama.fre_selama/external_links');

  Future<void> _openUrl(BuildContext context, String url) async {
    try {
      await _urlChannel.invokeMethod('openUrl', {'url': url});
    } catch (_) {
      await Clipboard.setData(ClipboardData(text: url));
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Link copied: $url')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final headingColor =
        isDark ? AppTokens.brandTraditionalGold : AppTokens.brandBurgundy;

    return Scaffold(
      appBar: AppBar(title: const Text('About ፍሬ ሰላማ')),
      body: ListView(
        padding: const EdgeInsets.all(AppTokens.spaceMd),
        children: [
          // Official Logo & Application Header
          Container(
            padding: const EdgeInsets.all(AppTokens.spaceLg),
            decoration: BoxDecoration(
              color: isDark ? AppTokens.darkSurface : AppTokens.brandIvory,
              borderRadius: BorderRadius.circular(AppTokens.radiusLg),
              border: Border.all(color: AppTokens.brandWarmGold, width: 1.2),
            ),
            child: Column(
              children: [
                Image.asset(
                  'assets/branding/fre_selama_logo.png',
                  width: 84,
                  height: 84,
                ),
                const SizedBox(height: 12),
                Text(
                  'ፍሬ ሰላማ ሰ/ት ቤት',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.headlineMedium?.copyWith(
                    color: headingColor,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Fre Selama · Version 1.0.0',
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
          ),

          const SizedBox(height: AppTokens.spaceLg),

          // A. About the Sunday School Application
          _EditorialCard(
            title: 'About ፍሬ ሰላማ ሰ/ት ቤት',
            headingColor: headingColor,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'ፍሬ ሰላማ ሰ/ት ቤት is a digital Ethiopian Orthodox Tewahedo Sunday School Mezmur library designed to organize, preserve and make spiritual lyrics accessible through a modern, multilingual and offline-first mobile experience.\n\n'
                  'The application provides organized Mezmur categories, multilingual lyrics, search, favorites, collections and an elegant reading experience.\n\n'
                  'Its purpose is to make the Sunday School\'s Mezmur resources easier to access, read, organize and preserve for the community.',
                  style: theme.textTheme.bodyMedium,
                ),
              ],
            ),
          ),

          const SizedBox(height: AppTokens.spaceLg),

          // B. About the Developer
          _EditorialCard(
            title: 'About the Developer',
            headingColor: headingColor,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Esrom Basazinaw',
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: headingColor,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Full-Stack Software Engineer | Backend & Mobile Application Developer',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Software Engineering — Addis Ababa Institute of Technology (AAiT)',
                  style: theme.textTheme.bodySmall,
                ),
                const SizedBox(height: 12),
                Text(
                  'I am a Software Engineering professional at Addis Ababa University Institute of Technology (AAiT), passionate about designing and developing practical software solutions that address real-world challenges.\n\n'
                  'ፍሬ ሰላማ ሰ/ት ቤት is developed with the vision of making Ethiopian Orthodox Tewahedo Mezmur lyrics more accessible through a modern, organized and offline-first digital experience.\n\n'
                  'The application brings together spiritual lyrics, multilingual content, organized categories and convenient offline reading, helping users access and preserve meaningful spiritual content.\n\n'
                  'My goal is to combine modern software engineering with respect for Ethiopian Orthodox Tewahedo heritage and tradition.',
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: 14),
                const Divider(),
                const SizedBox(height: 10),
                const _InfoRow(
                  label: 'Supported Languages',
                  value: 'Ge\'ez, Amharic, Tigrinya, Afaan Oromo, English',
                ),
                const SizedBox(height: 6),
                const _InfoRow(
                  label: 'Offline Capability',
                  value: 'Full offline reading, search, favorites & collections',
                ),
                const SizedBox(height: 14),
                Text(
                  'Designed and developed by Esrom Basazinaw.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: headingColor,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '© 2026 ፍሬ ሰላማ ሰ/ት ቤት. All rights reserved.',
                  style: theme.textTheme.bodySmall,
                ),
                const SizedBox(height: 16),
                Text(
                  'Links',
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: headingColor,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    OutlinedButton.icon(
                      onPressed: () =>
                          _openUrl(context, 'https://esrom12-portfolio.vercel.app/'),
                      icon: const Icon(Icons.language, size: 18),
                      label: const Text('Portfolio'),
                    ),
                    OutlinedButton.icon(
                      onPressed: () =>
                          _openUrl(context, 'https://github.com/yemom'),
                      icon: const Icon(Icons.code, size: 18),
                      label: const Text('GitHub'),
                    ),
                    OutlinedButton.icon(
                      onPressed: () => _openUrl(
                        context,
                        'https://linkedin.com/in/esrom-basazinew-65102a339',
                      ),
                      icon: const Icon(Icons.work_outline, size: 18),
                      label: const Text('LinkedIn'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EditorialCard extends StatelessWidget {
  final String title;
  final Color headingColor;
  final Widget child;

  const _EditorialCard({
    required this.title,
    required this.headingColor,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.all(AppTokens.spaceMd),
      decoration: BoxDecoration(
        color: isDark ? AppTokens.darkSurface : AppTokens.brandIvory,
        borderRadius: BorderRadius.circular(AppTokens.radiusMd),
        border: Border.all(
          color: isDark
              ? AppTokens.darkBorder
              : AppTokens.brandWarmGold.withValues(alpha: 0.6),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: headingColor,
                ),
          ),
          const SizedBox(height: 10),
          child,
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 130,
          child: Text(
            label,
            style: Theme.of(context)
                .textTheme
                .bodySmall
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
        ),
        Expanded(
          child: Text(value, style: Theme.of(context).textTheme.bodySmall),
        ),
      ],
    );
  }
}
