import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// "Authentic" logo: a slanted black "A" with a blue stripe, plus the wordmark.
// shortcut: vector traced from the UI mockup; swap for the designer's SVG/PNG when available.
class BrandLogo extends StatelessWidget {
  const BrandLogo({super.key, this.size = 28, this.showName = true});
  final double size;
  final bool showName;

  @override
  Widget build(BuildContext context) => Semantics(
    label: 'Authentic',
    excludeSemantics: true,
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        CustomPaint(size: Size.square(size), painter: const _LogoMark()),
        if (showName) ...[
          SizedBox(width: size * 0.15),
          Text(
            'Authentic',
            style: TextStyle(
              fontSize: size * 0.8,
              fontWeight: FontWeight.w800,
              color: AppColors.ink,
              letterSpacing: -0.3,
            ),
          ),
        ],
      ],
    ),
  );
}

class _LogoMark extends CustomPainter {
  const _LogoMark();

  // Points on a 27 x 27 grid, traced from the mockup.
  static const _mark = [
    Offset(19, 0), Offset(27, 0), Offset(27, 27), Offset(21, 27), //
    Offset(21, 15.5), Offset(9.5, 27), Offset(0, 27), Offset(0, 21),
  ];
  static const _stripe = [Offset(0, 17), Offset(15.4, 0), Offset(17.2, 0), Offset(0, 18.9)];

  @override
  void paint(Canvas canvas, Size size) {
    final k = size.width / 27;
    Path path(List<Offset> pts) => Path()..addPolygon([for (final p in pts) p * k], true);
    canvas
      ..drawPath(path(_stripe), Paint()..color = AppColors.titleAccent)
      ..drawPath(path(_mark), Paint()..color = AppColors.ink);
  }

  @override
  bool shouldRepaint(_LogoMark old) => false;
}
