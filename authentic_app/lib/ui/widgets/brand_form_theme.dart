import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Field label style inside a [BrandFormTheme] (bold 16, black).
const brandFieldLabel = TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.ink);

/// Restyles the form controls below it for the new design (sign in,
/// register, sell): ocean-blue 2px rounded fields, bigger bold labels, ocean
/// checkboxes and cyan selected chips. Screens outside it keep the old look.
class BrandFormTheme extends StatelessWidget {
  const BrandFormTheme({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final base = Theme.of(context);
    OutlineInputBorder border(Color c, [double w = 2]) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppRadius.input),
      borderSide: BorderSide(color: c, width: w),
    );
    return Theme(
      data: base.copyWith(
        inputDecorationTheme: base.inputDecorationTheme.copyWith(
          // Read by AppTextField for its label above the box.
          labelStyle: brandFieldLabel,
          constraints: const BoxConstraints(minHeight: 52),
          contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
          border: border(AppColors.fieldBorder),
          enabledBorder: border(AppColors.fieldBorder),
          focusedBorder: border(AppColors.ocean, 2.5),
          errorBorder: border(AppColors.error),
          focusedErrorBorder: border(AppColors.error, 2.5),
          disabledBorder: border(AppColors.line),
          hintStyle: const TextStyle(color: AppColors.body, fontSize: 15),
          prefixStyle: const TextStyle(color: AppColors.body, fontSize: 15),
        ),
        checkboxTheme: base.checkboxTheme.copyWith(
          fillColor: WidgetStateProperty.resolveWith(
            (s) => s.contains(WidgetState.selected) ? AppColors.ocean : Colors.transparent,
          ),
          side: const BorderSide(color: AppColors.fieldBorder, width: 2),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        ),
        chipTheme: base.chipTheme.copyWith(
          selectedColor: AppColors.brandBright,
          side: WidgetStateBorderSide.resolveWith(
            (s) => BorderSide(
              color: s.contains(WidgetState.selected) ? AppColors.brandBright : AppColors.cyanSoft,
              width: 1.5,
            ),
          ),
        ),
        textSelectionTheme: base.textSelectionTheme.copyWith(
          cursorColor: AppColors.ocean,
          selectionHandleColor: AppColors.ocean,
        ),
      ),
      child: child,
    );
  }
}

/// [BrandFormTheme] plus the other controls on the new-look screens: ocean
/// text buttons, cyan switches, ocean spinners, cyan expansion tiles.
class BrandTheme extends StatelessWidget {
  const BrandTheme({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final base = Theme.of(context);
    return Theme(
      data: base.copyWith(
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: AppColors.ocean,
            textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
          ),
        ),
        switchTheme: SwitchThemeData(
          thumbColor: WidgetStateProperty.resolveWith(
            (s) => s.contains(WidgetState.selected) ? AppColors.onInk : AppColors.navInactive,
          ),
          trackColor: WidgetStateProperty.resolveWith(
            (s) => s.contains(WidgetState.selected) ? AppColors.brandBright : AppColors.softButton,
          ),
          trackOutlineColor: WidgetStateProperty.resolveWith(
            (s) => s.contains(WidgetState.selected) ? AppColors.brandBright : AppColors.outlineSoft,
          ),
        ),
        progressIndicatorTheme: const ProgressIndicatorThemeData(color: AppColors.ocean),
        expansionTileTheme: const ExpansionTileThemeData(
          iconColor: AppColors.brandBright,
          collapsedIconColor: AppColors.ocean,
          textColor: AppColors.ocean,
        ),
        listTileTheme: base.listTileTheme.copyWith(iconColor: AppColors.ocean),
        popupMenuTheme: base.popupMenuTheme.copyWith(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
            side: const BorderSide(color: AppColors.cardBorder, width: 1.5),
          ),
        ),
      ),
      child: BrandFormTheme(child: child),
    );
  }
}

/// White card with the pale teal 1.5px border used across the new screens.
BoxDecoration brandCardDecoration({bool selected = false}) => BoxDecoration(
  color: AppColors.background,
  borderRadius: BorderRadius.circular(AppRadius.card),
  border: Border.all(
    color: selected ? AppColors.brandBright : AppColors.cardBorder,
    width: selected ? 2 : 1.5,
  ),
);

/// A [Scaffold] inside [BrandTheme], for screens that take the new look as a
/// whole (account sub-pages, addresses, notifications, legal, admin).
class BrandScaffold extends StatelessWidget {
  const BrandScaffold({super.key, this.appBar, this.body});
  final PreferredSizeWidget? appBar;
  final Widget? body;

  @override
  Widget build(BuildContext context) => BrandTheme(
    child: Scaffold(appBar: appBar, body: body),
  );
}
