import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/providers/app_providers.dart';
import '../../core/theme/app_tokens.dart';
import '../../shared/widgets/fre_selama_logo.dart';
import '../navigation/main_shell.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});
  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _controller = PageController();
  int _page = 0;
  static const _languages = [
    ('am', 'አማርኛ', 'Amharic'),
    ('gez', 'ግዕዝ', 'Ge’ez'),
    ('ti', 'ትግርኛ', 'Tigrinya'),
    ('om', 'Afaan Oromoo', 'Oromo'),
    ('en', 'English', 'English'),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final settings = ref.watch(settingsProvider);
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(onPressed: _finish, child: const Text('Skip')),
            ),
            Expanded(
              child: PageView(
                controller: _controller,
                onPageChanged: (value) => setState(() => _page = value),
                children: [
                  _introSlide(
                    image: 'assets/images/illuminated_page.png',
                    title: 'እንኳን ወደ ፍሬ ሰላማ\nበደህና መጡ',
                    body:
                        'A living library for Ethiopian Orthodox Tewahedo mezmur and hymn lyrics.',
                    icon: Icons.auto_stories_rounded,
                  ),
                  _introSlide(
                    image: 'assets/images/open_manuscript.png',
                    title: 'Many languages.\nOne treasured library.',
                    body:
                        'Explore Ge’ez, Amharic, Tigrinya, Afaan Oromoo, and English renditions when available.',
                    icon: Icons.translate_rounded,
                  ),
                  _introSlide(
                    image: 'assets/images/reader_manuscript.png',
                    title: 'Read anywhere,\neven offline.',
                    body:
                        'Synchronize once while connected. Your downloaded mezmur stays ready on this device.',
                    icon: Icons.offline_pin_outlined,
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 10, 24, 20),
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const FreSelamaLogo(size: 72),
                          const SizedBox(height: 20),
                          Text(
                            'Choose your language',
                            style: theme.textTheme.headlineMedium,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'You can change this later in Settings.',
                            style: theme.textTheme.bodyMedium,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 22),
                          Wrap(
                            alignment: WrapAlignment.center,
                            spacing: 8,
                            runSpacing: 8,
                            children: _languages
                                .map(
                                  (language) => ChoiceChip(
                                    label: Text(
                                      '${language.$2} · ${language.$3}',
                                    ),
                                    selected:
                                        settings.languageCode == language.$1,
                                    onSelected: (_) => ref
                                        .read(settingsProvider.notifier)
                                        .setLanguage(language.$1),
                                    selectedColor: AppTokens.primaryIndigo
                                        .withValues(alpha: .15),
                                    side: const BorderSide(
                                      color: AppTokens.deepParchmentShadow,
                                    ),
                                  ),
                                )
                                .toList(),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                4,
                (i) => AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: i == _page ? 22 : 7,
                  height: 7,
                  decoration: BoxDecoration(
                    color: i == _page
                        ? AppTokens.primaryIndigo
                        : AppTokens.deepParchmentShadow,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(22),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _page == 3
                      ? _finish
                      : () => _controller.nextPage(
                          duration: const Duration(milliseconds: 240),
                          curve: Curves.easeOutCubic,
                        ),
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(52),
                  ),
                  child: Text(_page == 3 ? 'Enter Fre Selama' : 'Continue'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _introSlide({
    required String image,
    required String title,
    required String body,
    required IconData icon,
  }) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 10, 24, 20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Image.asset(
                  image,
                  height: 270,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Container(
                  height: 270,
                  width: double.infinity,
                  color: AppTokens.deepIndigo.withValues(alpha: .36),
                ),
                Container(
                  width: 78,
                  height: 78,
                  decoration: BoxDecoration(
                    color: AppTokens.lightManuscript,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppTokens.primaryGold, width: 2),
                  ),
                  child: Icon(icon, color: AppTokens.primaryIndigo, size: 36),
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),
          Text(
            title,
            textAlign: TextAlign.center,
            style: theme.textTheme.headlineMedium?.copyWith(
              color: AppTokens.primaryIndigo,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            body,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyLarge,
          ),
        ],
      ),
    );
  }

  Future<void> _finish() async {
    await ref.read(settingsProvider.notifier).completeOnboarding();
    if (!mounted) return;
    Navigator.of(
      context,
    ).pushReplacement(MaterialPageRoute(builder: (_) => const MainShell()));
  }
}
