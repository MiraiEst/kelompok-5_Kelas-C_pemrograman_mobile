import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';

import '../theme/app_theme.dart';

/// Bold 16px section title with an optional "See all" action.
class SectionHeader extends StatelessWidget {
  const SectionHeader(this.title, {super.key, this.onSeeAll, this.actionLabel, this.trailing});
  final String title;
  final VoidCallback? onSeeAll;
  final String? actionLabel;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(
        child: Semantics(header: true, child: Text(title, style: AppText.sectionTitle)),
      ),
      ?trailing,
      if (onSeeAll != null)
        TextButton(onPressed: onSeeAll, child: Text(actionLabel ?? context.l10n.seeAll)),
    ],
  );
}

/// Small uppercase cyan group label ("TODAY", "SELLING").
class GroupLabel extends StatelessWidget {
  const GroupLabel(this.text, {super.key, this.padding = const EdgeInsets.fromLTRB(16, 20, 16, 8)});
  final String text;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) => Padding(
    padding: padding,
    child: Semantics(
      header: true,
      child: Text(
        text.toUpperCase(),
        style: AppText.groupLabel.copyWith(
          color: AppColors.brandBright,
          fontWeight: FontWeight.w700,
        ),
      ),
    ),
  );
}

/// Large page heading at the top of a tab (22 bold).
class PageHeading extends StatelessWidget {
  const PageHeading(this.text, {super.key, this.trailing, this.subtitle});
  final String text;
  final String? subtitle;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 16, 8, 8),
    child: Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Semantics(header: true, child: Text(text, style: AppText.screenTitle)),
              if (subtitle != null) ...[
                const SizedBox(height: 2),
                Text(subtitle!, style: AppText.meta),
              ],
            ],
          ),
        ),
        ?trailing,
      ],
    ),
  );
}

/// Big cyan page title at the top of a tab ("Trending", "Your bids").
class BrandPageTitle extends StatelessWidget {
  const BrandPageTitle(this.text, {super.key});
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
    child: Semantics(
      header: true,
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.w700,
          color: AppColors.brandIcon,
        ),
      ),
    ),
  );
}

/// Bold teal section title ("Hot categories").
class BrandSectionTitle extends StatelessWidget {
  const BrandSectionTitle(this.text, {super.key});
  final String text;

  @override
  Widget build(BuildContext context) => Semantics(
    header: true,
    child: Text(
      text,
      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.brand),
    ),
  );
}

/// App bar for detail screens: ocean bold title, pale back chevron and a
/// hairline under it (Checkout, Order).
///
/// [onBack] replaces the default pop (e.g. go home when there is nothing to
/// pop); [actions] sit on the right in ocean.
AppBar brandAppBar(
  BuildContext context,
  Widget title, {
  List<Widget>? actions,
  VoidCallback? onBack,
}) => AppBar(
  leading: onBack != null || Navigator.of(context).canPop()
      ? IconButton(
          tooltip: MaterialLocalizations.of(context).backButtonTooltip,
          icon: const Icon(Icons.arrow_back_ios_new, color: AppColors.oceanLight),
          onPressed: onBack ?? () => Navigator.of(context).maybePop(),
        )
      : null,
  actionsIconTheme: const IconThemeData(color: AppColors.ocean),
  actions: actions,
  title: DefaultTextStyle.merge(
    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.ocean),
    child: title,
  ),
  bottom: const PreferredSize(
    preferredSize: Size.fromHeight(1.5),
    child: Divider(height: 1.5, thickness: 1.5, color: AppColors.line),
  ),
);
