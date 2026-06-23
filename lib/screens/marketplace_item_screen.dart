import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../theme/colors.dart';
import '../theme/typography.dart';
import '../theme/theme.dart';
import '../widgets/app_widgets.dart';
import '../data/mock_data.dart';
import '../providers/app_provider.dart';

const _catColors = {
  'Health & Nutrition': Color(0xFFe8f5e9),
  'Apparel': Color(0xFFe3f2fd),
  'Cars & Vehicles': Color(0xFFfce4ec),
  'Match Tickets': Color(0xFFfff3e0),
  'Services': Color(0xFFf3e5f5),
  'Sports Gear': Color(0xFFe8f5e9),
  'Fitness Equipment': Color(0xFFfbe9e7),
  'Bikes & Cycles': Color(0xFFe0f7fa),
  'Electronics': Color(0xFFe8eaf6),
  'Footwear': Color(0xFFf1f8e9),
  'Books & Media': Color(0xFFefebe9),
  'Memorabilia': Color(0xFFfce4ec),
};

const _catGlyphs = {
  'Health & Nutrition': '💊',
  'Apparel': '👕',
  'Cars & Vehicles': '🚗',
  'Match Tickets': '🎫',
  'Services': '⚡',
  'Sports Gear': '🏸',
  'Fitness Equipment': '🏋️',
  'Bikes & Cycles': '🚲',
  'Electronics': '⌚',
  'Footwear': '👟',
  'Books & Media': '📚',
  'Memorabilia': '🏆',
};

class MarketplaceItemScreen extends ConsumerWidget {
  final int listingId;

  const MarketplaceItemScreen({super.key, required this.listingId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final listing = MockData.listings.firstWhere(
      (l) => l.id == listingId,
      orElse: () => MockData.listings.first,
    );

    final catColor = _catColors[listing.cat] ?? const Color(0xFFf5f5f5);
    final glyph = _catGlyphs[listing.cat] ?? '📦';
    final initials = listing.seller.split(' ').take(2).map((w) => w[0]).join();
    final priceStr = listing.price.round().toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (m) => '${m[1]},',
    );
    final canPay = listing.price <= MockData.walletBalance;

    BadgeTone condTone;
    switch (listing.cond) {
      case 'New':
        condTone = BadgeTone.ok;
      case 'Like New':
        condTone = BadgeTone.info;
      case 'Good':
        condTone = BadgeTone.neutral;
      default:
        condTone = BadgeTone.warn;
    }

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: LeadsAppBar(
        title: listing.cat,
        onBack: () => context.pop(),
      ),
      bottomNavigationBar: LeadsActionBar(
        children: [
          Row(
            children: [
              Expanded(
                child: LeadsBtn(
                  label: 'Message Seller',
                  variant: BtnVariant.outline,
                  fullWidth: true,
                  onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Message feature coming soon')),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: LeadsBtn(
                  label: 'Call Seller',
                  variant: BtnVariant.primary,
                  fullWidth: true,
                  onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Call feature coming soon')),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero image
            Container(
              height: 200,
              width: double.infinity,
              color: catColor,
              child: Center(
                child: Text(glyph, style: const TextStyle(fontSize: 80)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Badges
                  Row(
                    children: [
                      AppBadge(label: listing.cat, tone: BadgeTone.neutral),
                      const SizedBox(width: 8),
                      AppBadge(label: listing.cond, tone: condTone),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(listing.title,
                      style: AppTypography.display2.copyWith(height: 1.2)),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text('EGP $priceStr',
                          style: AppTypography.display2.copyWith(
                              color: AppColors.danger, fontSize: 24)),
                      if (listing.negotiable) ...[
                        const SizedBox(width: 10),
                        const AppBadge(label: 'Open to offers', tone: BadgeTone.gold),
                      ],
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.location_on_rounded,
                          size: 14, color: AppColors.ink3),
                      const SizedBox(width: 4),
                      Text(listing.loc, style: AppTypography.bodySm),
                      const SizedBox(width: 12),
                      const Icon(Icons.access_time_rounded,
                          size: 14, color: AppColors.ink3),
                      const SizedBox(width: 4),
                      Text('Listed 2 days ago',
                          style: AppTypography.bodySm.copyWith(color: AppColors.ink3)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Quality ${listing.cat} item available at Leads Sports Club community. Contact seller for more details and viewing arrangements. All items are from verified club members.',
                    style: AppTypography.body.copyWith(
                        color: AppColors.ink2, height: 1.5),
                  ),
                  const SizedBox(height: 20),
                  // Seller card
                  LeadsCard(
                    raised: true,
                    child: Row(
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: AppColors.navy,
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Text(initials,
                                style: AppTypography.titleMd.copyWith(
                                    color: Colors.white)),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(listing.seller,
                                      style: AppTypography.titleSm),
                                  const SizedBox(width: 6),
                                  const AppBadge(
                                      label: 'Verified',
                                      tone: BadgeTone.ok,
                                      small: true),
                                ],
                              ),
                              Text(
                                  'LSC-${listing.id * 1000 + 4000}',
                                  style: AppTypography.caption),
                              Row(
                                children: [
                                  const Icon(Icons.visibility_outlined,
                                      size: 12, color: AppColors.ink3),
                                  const SizedBox(width: 3),
                                  Text('${listing.views}',
                                      style: AppTypography.caption),
                                  const SizedBox(width: 8),
                                  const Icon(Icons.favorite_border_rounded,
                                      size: 12, color: AppColors.ink3),
                                  const SizedBox(width: 3),
                                  Text('${listing.likes}',
                                      style: AppTypography.caption),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Wallet card
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.card,
                      borderRadius: AppTheme.radiusMd,
                      border: Border.all(
                        color: canPay ? AppColors.orange : AppColors.line,
                        width: 1.5,
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: AppColors.orange.withOpacity(0.1),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.account_balance_wallet_rounded,
                              color: AppColors.orange, size: 20),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Member Wallet',
                                  style: AppTypography.bodyMd.copyWith(
                                      fontWeight: FontWeight.w700)),
                              Text(
                                'Balance: EGP ${MockData.walletBalance.round()}',
                                style: AppTypography.bodySm.copyWith(
                                    color: AppColors.ink2),
                              ),
                              if (!canPay)
                                Text('Insufficient balance',
                                    style: AppTypography.caption.copyWith(
                                        color: AppColors.danger)),
                            ],
                          ),
                        ),
                        LeadsBtn(
                          label: 'Pay',
                          fullWidth: false,
                          disabled: !canPay,
                          height: 38,
                          onTap: canPay
                              ? () => ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                        content: Text('Payment processing...')),
                                  )
                              : null,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
