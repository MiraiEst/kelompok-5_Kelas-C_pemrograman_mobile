import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/extensions.dart';
import '../../domain/models/listing.dart';
import '../../providers/providers.dart';
import 'common.dart';
import '../../l10n/l10n.dart';
import '../theme/app_theme.dart';

class ListingCard extends ConsumerWidget {
  const ListingCard({super.key, required this.listing, this.trailing});
  final Listing listing;
  final Widget? trailing;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = listing;
    final text = Theme.of(context).textTheme;
    return Card(
      elevation: 0,
      color: AppColors.background,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.card),
        side: const BorderSide(color: AppColors.cardBorder, width: 1.5),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.push('/listing/${l.id}'),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: ListingImage(url: l.thumbnail, size: 84),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: text.titleSmall,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      (l.finalPrice ?? l.currentPrice).toRupiah(),
                      style: text.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppColors.brand,
                      ),
                    ),
                    const SizedBox(height: 2),
                    // Wrap: the countdown moves to its own line on narrow
                    // screens / large text instead of overflowing.
                    Wrap(
                      children: [
                        Text(context.l10n.nBidsPrefix(l.bidCount), style: text.bodySmall),
                        if (l.isActive)
                          CountdownText(
                            endsAt: l.endsAt,
                            style: text.bodySmall,
                            onFinished: () => ref.read(auctionCloserProvider).ensureClosed(l),
                          )
                        else
                          Text(l.status.value.toUpperCase(), style: text.bodySmall),
                      ],
                    ),
                    if (l.canBuyNow(DateTime.now()))
                      Text(
                        context.l10n.buyItNowSpace(l.buyNowPrice!.toRupiah()),
                        style: text.bodySmall,
                      ),
                  ],
                ),
              ),
              ?trailing,
            ],
          ),
        ),
      ),
    );
  }
}
