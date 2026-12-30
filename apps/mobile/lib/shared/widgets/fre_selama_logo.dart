import 'package:flutter/material.dart';

/// Official Sunday School emblem supplied by the user.
class FreSelamaLogo extends StatelessWidget {
  final double size;
  const FreSelamaLogo({super.key, this.size = 64});

  @override
  Widget build(BuildContext context) => Image.asset(
        'assets/branding/fre_selama_logo.png',
        width: size,
        height: size,
        fit: BoxFit.contain,
        semanticLabel: 'Official Fre Selama Sunday School emblem',
      );
}
