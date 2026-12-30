import 'package:flutter/material.dart';

import '../../core/theme/app_tokens.dart';

/// Quiet, reusable manuscript details that frame content without crowding it.
class ManuscriptFrame extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final bool emphasized;

  const ManuscriptFrame({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(AppTokens.spaceMd),
    this.emphasized = false,
  });

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return CustomPaint(
      foregroundPainter: _ManuscriptFramePainter(
        dark: dark,
        emphasized: emphasized,
      ),
      child: Container(
        padding: padding,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(AppTokens.radiusLg),
          border: Border.all(
            color: dark ? AppTokens.darkBorder : AppTokens.deepParchmentShadow,
          ),
        ),
        child: child,
      ),
    );
  }
}

class _ManuscriptFramePainter extends CustomPainter {
  final bool dark;
  final bool emphasized;
  const _ManuscriptFramePainter({required this.dark, required this.emphasized});

  @override
  void paint(Canvas canvas, Size size) {
    final inset = emphasized ? 8.0 : 6.0;
    final gold = Paint()
      ..color = AppTokens.primaryGold.withValues(alpha: dark ? .72 : .84)
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;
    final vermilion = Paint()
      ..color = AppTokens.primaryVermilion.withValues(alpha: .8)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;
    final rect = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        inset,
        inset,
        size.width - inset * 2,
        size.height - inset * 2,
      ),
      const Radius.circular(AppTokens.radiusLg - 3),
    );
    canvas.drawRRect(rect, gold);
    if (emphasized) {
      final corner = 13.0;
      for (final x in [inset + 4, size.width - inset - 4]) {
        for (final y in [inset + 4, size.height - inset - 4]) {
          canvas.drawCircle(
            Offset(x, y),
            2.1,
            vermilion..style = PaintingStyle.fill,
          );
          canvas.drawLine(
            Offset(x - corner / 2, y),
            Offset(x + corner / 2, y),
            gold,
          );
          canvas.drawLine(
            Offset(x, y - corner / 2),
            Offset(x, y + corner / 2),
            gold,
          );
          vermilion.style = PaintingStyle.stroke;
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant _ManuscriptFramePainter oldDelegate) =>
      oldDelegate.dark != dark || oldDelegate.emphasized != emphasized;
}

class ManuscriptDivider extends StatelessWidget {
  const ManuscriptDivider({super.key});
  @override
  Widget build(BuildContext context) => Row(
    children: [
      const Expanded(child: Divider(color: AppTokens.primaryGold)),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 9),
        child: Icon(
          Icons.auto_awesome,
          size: 13,
          color: Theme.of(context).colorScheme.tertiary,
        ),
      ),
      const Expanded(child: Divider(color: AppTokens.primaryGold)),
    ],
  );
}

class ManuscriptSectionTitle extends StatelessWidget {
  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;
  const ManuscriptSectionTitle(
    this.title, {
    super.key,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(
        child: Text(title, style: Theme.of(context).textTheme.titleMedium),
      ),
      if (actionLabel != null)
        TextButton(
          onPressed: onAction,
          child: Text(
            actionLabel!,
            style: const TextStyle(color: AppTokens.primaryVermilion),
          ),
        ),
    ],
  );
}

class ManuscriptEmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String message;
  final Widget? action;
  const ManuscriptEmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.action,
  });

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(AppTokens.spaceXl),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 76,
            height: 76,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppTokens.primaryIndigo.withValues(alpha: .08),
              border: Border.all(color: AppTokens.primaryGold),
            ),
            child: Icon(icon, size: 34, color: AppTokens.primaryIndigo),
          ),
          const SizedBox(height: AppTokens.spaceMd),
          Text(
            title,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: AppTokens.spaceSm),
          Text(
            message,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          if (action != null) ...[
            const SizedBox(height: AppTokens.spaceMd),
            action!,
          ],
        ],
      ),
    ),
  );
}

class ParchmentCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  const ParchmentCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(AppTokens.spaceMd),
  });
  @override
  Widget build(BuildContext context) =>
      ManuscriptFrame(padding: padding, child: child);
}

class IlluminatedHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  const IlluminatedHeader({super.key, required this.title, this.subtitle});
  @override
  Widget build(BuildContext context) => Row(
    children: [
      const TraditionalCrossMotif(size: 34),
      const SizedBox(width: 12),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleLarge),
            if (subtitle != null)
              Text(subtitle!, style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
      ),
    ],
  );
}

class IlluminatedBadge extends StatelessWidget {
  final String label;
  final IconData icon;
  const IlluminatedBadge({
    super.key,
    required this.label,
    this.icon = Icons.auto_awesome,
  });
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
    decoration: BoxDecoration(
      color: AppTokens.primaryGold.withValues(alpha: .13),
      border: Border.all(color: AppTokens.primaryGold.withValues(alpha: .75)),
      borderRadius: BorderRadius.circular(30),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: AppTokens.deepGold),
        const SizedBox(width: 5),
        Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: AppTokens.deepGold,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    ),
  );
}

class TraditionalCrossMotif extends StatelessWidget {
  final double size;
  const TraditionalCrossMotif({super.key, this.size = 42});
  @override
  Widget build(BuildContext context) =>
      CustomPaint(size: Size.square(size), painter: _CrossMotifPainter());
}

class EthiopianGeometricPattern extends StatelessWidget {
  final double height;
  const EthiopianGeometricPattern({super.key, this.height = 14});
  @override
  Widget build(BuildContext context) => CustomPaint(
    size: Size(double.infinity, height),
    painter: _PatternPainter(),
  );
}

class DecorativeCorner extends StatelessWidget {
  final double size;
  const DecorativeCorner({super.key, this.size = 22});
  @override
  Widget build(BuildContext context) =>
      CustomPaint(size: Size.square(size), painter: _CornerPainter());
}

class _CrossMotifPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final gold = Paint()
      ..color = AppTokens.primaryGold
      ..strokeWidth = size.width * .09
      ..strokeCap = StrokeCap.square;
    final vermilion = Paint()
      ..color = AppTokens.primaryVermilion
      ..strokeWidth = size.width * .035
      ..style = PaintingStyle.stroke;
    final arm = size.width * .34;
    canvas.drawLine(
      Offset(center.dx, center.dy - arm),
      Offset(center.dx, center.dy + arm),
      gold,
    );
    canvas.drawLine(
      Offset(center.dx - arm, center.dy),
      Offset(center.dx + arm, center.dy),
      gold,
    );
    canvas.drawRect(
      Rect.fromCenter(center: center, width: arm * 1.45, height: arm * 1.45),
      vermilion,
    );
    canvas.drawCircle(
      center,
      size.width * .07,
      Paint()..color = AppTokens.deepIndigo,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _PatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final spacing = 14.0;
    final gold = Paint()
      ..color = AppTokens.primaryGold.withValues(alpha: .7)
      ..strokeWidth = 1;
    final indigo = Paint()
      ..color = AppTokens.primaryIndigo.withValues(alpha: .65)
      ..strokeWidth = 1;
    for (double x = 7; x < size.width; x += spacing) {
      final center = Offset(x, size.height / 2);
      canvas.drawLine(
        Offset(x - 5, center.dy),
        Offset(x, center.dy - 5),
        indigo,
      );
      canvas.drawLine(Offset(x, center.dy - 5), Offset(x + 5, center.dy), gold);
      canvas.drawLine(
        Offset(x + 5, center.dy),
        Offset(x, center.dy + 5),
        indigo,
      );
      canvas.drawLine(Offset(x, center.dy + 5), Offset(x - 5, center.dy), gold);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _CornerPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final gold = Paint()
      ..color = AppTokens.primaryGold
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;
    final vermilion = Paint()
      ..color = AppTokens.primaryVermilion
      ..strokeWidth = 1.3
      ..style = PaintingStyle.stroke;
    final path = Path()
      ..moveTo(0, size.height * .86)
      ..lineTo(0, size.height * .28)
      ..quadraticBezierTo(0, 0, size.width * .28, 0)
      ..lineTo(size.width * .86, 0);
    canvas.drawPath(path, gold);
    canvas.drawLine(
      Offset(3, size.height * .72),
      Offset(size.width * .72, 3),
      vermilion,
    );
    canvas.drawCircle(
      Offset(size.width * .78, size.height * .78),
      2,
      Paint()..color = AppTokens.primaryGold,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
