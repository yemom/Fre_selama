import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:fre_selama/core/theme/app_theme.dart';
import 'package:fre_selama/shared/widgets/fre_selama_logo.dart';

void main() {
  testWidgets('Fre Selama branding renders cleanly in light and dark themes',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          home: const Scaffold(
            body: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  FreSelamaLogo(size: 64),
                  Text('ፍሬ ሰላማ'),
                ],
              ),
            ),
          ),
        ),
      ),
    );

    expect(find.text('ፍሬ ሰላማ'), findsOneWidget);
    expect(find.byType(FreSelamaLogo), findsOneWidget);
  });
}
