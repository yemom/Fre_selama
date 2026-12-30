import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/providers/app_providers.dart';
import 'core/theme/app_theme.dart';
import 'features/splash/splash_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ProviderScope(child: FreSelamaApp()));
}

class FreSelamaApp extends ConsumerWidget {
  const FreSelamaApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);

    return MaterialApp(
      title: 'ፍሬ ሰላማ ሰ/ት ቤት | Fre Selama Sunday School',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: settings.themeMode,
      home: const SplashScreen(),
      builder: (context, child) => Stack(
        fit: StackFit.expand,
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/branding/fre_selama_logo.png',
              fit: BoxFit.cover,
            ),
          ),
          Positioned.fill(
            child: ColoredBox(
              color: Theme.of(context).brightness == Brightness.dark
                  ? const Color(0xE8171714)
                  : const Color(0xE8FFF9EC),
            ),
          ),
          Opacity(
            opacity: Theme.of(context).brightness == Brightness.dark ? 0.09 : 0.12,
            child: Image.asset(
              'assets/branding/fre_selama_logo.png',
              fit: BoxFit.contain,
            ),
          ),
          if (child != null) child,
        ],
      ),
    );
  }
}
