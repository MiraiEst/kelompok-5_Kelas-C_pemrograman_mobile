import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

enum PillVariant { filled, outlined, soft }

/// Small uppercase label: "HIGHEST BIDDER", "OUTBID", "PAID"…
class StatusPill extends StatelessWidget {
  const StatusPill(this.label, {super.key, this.variant = PillVariant.soft});
  final String label;
  final PillVariant variant;

  @override
  Widget build(BuildContext context) {
    final (bg, fg, border) = switch (variant) {
      PillVariant.filled => (AppColors.primary, AppColors.onPrimary, AppColors.primary),
      PillVariant.outlined => (AppColors.background, AppColors.primary, AppColors.primary),
      PillVariant.soft => (AppColors.soft, AppColors.primary, AppColors.soft),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        border: Border.all(color: border, width: 1.5),
        borderRadius: BorderRadius.circular(3),
      ),
      child: Text(label.toUpperCase(), style: AppText.pill.copyWith(color: fg)),
    );
  }
}
