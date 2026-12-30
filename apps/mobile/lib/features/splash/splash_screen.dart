import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/providers/app_providers.dart';
import '../../core/theme/app_tokens.dart';
import '../../shared/widgets/fre_selama_logo.dart';
import '../../shared/widgets/manuscript_components.dart';
import '../admin/presentation/providers/admin_auth_provider.dart';
import '../navigation/main_shell.dart';
import '../onboarding/onboarding_screen.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _initializeOfflineFirst();
  }

  /// Initializes local SQLite & settings immediately without waiting for network.
  Future<void> _initializeOfflineFirst() async {
    await ref.read(settingsProvider.notifier).load();
    await ref.read(syncProvider.notifier).initStatus();
    // Restore optional admin session in the background without blocking offline startup
    ref.read(adminAuthProvider.notifier).restoreSession();
    await Future<void>.delayed(const Duration(milliseconds: 700));
    if (!mounted) return;

    final onboarded = ref.read(settingsProvider).onboardingCompleted;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) =>
            onboarded ? const MainShell() : const OnboardingScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ManuscriptFrame(
            emphasized: true,
            padding: const EdgeInsets.symmetric(horizontal: 38, vertical: 34),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const FreSelamaLogo(size: 104),
                const SizedBox(height: AppTokens.spaceLg),
                const Text(
                  'ፍሬ ሰላማ',
                  style: TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.w700,
                    color: AppTokens.deepIndigo,
                    letterSpacing: 1.0,
                    fontFamilyFallback: AppTokens.ethiopicFallbackFonts,
                  ),
                ),
                const SizedBox(height: AppTokens.spaceXs),
                Text(
                  'ሰ/ት ቤት  ·  FRE SELAMA SUNDAY SCHOOL',
                  style: TextStyle(
                    fontSize: 13,
                    letterSpacing: 3.2,
                    fontWeight: FontWeight.w600,
                    color: AppTokens.secondaryInk,
                  ),
                ),
                const SizedBox(height: AppTokens.spaceXl),
                const SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.2,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      AppTokens.primaryIndigo,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
