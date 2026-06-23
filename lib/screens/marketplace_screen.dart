import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../theme/colors.dart';
import '../theme/typography.dart';
import '../theme/theme.dart';
import '../widgets/app_widgets.dart';
import '../data/mock_data.dart';
import '../providers/app_provider.dart';
import '../models/models.dart';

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

class MarketplaceScreen extends ConsumerStatefulWidget {
  const MarketplaceScreen({super.key});

  @override
  ConsumerState<MarketplaceScreen> createState() => _MarketplaceScreenState();
}

class _MarketplaceScreenState extends ConsumerState<MarketplaceScreen> {
  String _tab = 'browse';
  String? _selectedCat;

  List<MarketplaceListing> get _filtered {
    var list = MockData.listings;
    if (_selectedCat != null) {
      list = list.where((l) => l.cat == _selectedCat).toList();
    }
    return list;
  }

  @override
  Widget build(BuildContext context) {
    final savedIds = ref.watch(savedListingIdsProvider);
    final myListings = ref.watch(myListingsProvider);
    final savedListings = MockData.listings.where((l) => savedIds.contains(l.id)).toList();

    final cats = MockData.listings.map((l) => l.cat).toSet().toList();

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: LeadsAppBar(
        title: 'Members Marketplace',
        onBack: () => context.pop(),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.orange,
        onPressed: () => context.go('/marketplace/list'),
        child: const Icon(Icons.add_rounded, color: Colors.white),
      ),
      body: Column(
        children: [
          // Stats strip
          Container(
            color: AppColors.card,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                _Stat(value: '${MockData.listings.length + myListings.length}', label: 'Listings'),
                _vDiv(),
                _Stat(value: '15', label: 'Sellers'),
                _vDiv(),
                _Stat(value: '${myListings.length}', label: 'Mine'),
                _vDiv(),
                _Stat(value: '${savedIds.length}', label: 'Saved'),
              ],
            ),
          ),
          const SizedBox(height: 1),
          // Tabs
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: LeadsSegTabs(
              tabs: const [
                (id: 'browse', label: 'Browse'),
                (id: 'saved', label: 'Saved'),
                (id: 'mine', label: 'My Listings'),
              ],
              value: _tab,
              onChange: (v) => setState(() => _tab = v),
            ),
          ),
          const SizedBox(height: 12),
          // Category chips (browse only)
          if (_tab == 'browse')
            SizedBox(
              height: 38,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: cats.length + 1,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (_, i) {
                  if (i == 0) {
                    return _CatChip(
                      label: 'All',
                      selected: _selectedCat == null,
                      onTap: () => setState(() => _selectedCat = null),
                    );
                  }
                  final cat = cats[i - 1];
                  return _CatChip(
                    label: cat,
                    selected: _selectedCat == cat,
                    onTap: () => setState(() =>
                        _selectedCat = _selectedCat == cat ? null : cat),
                  );
                },
              ),
            ),
          const SizedBox(height: 12),
          // Grid
          Expanded(
            child: _buildGrid(
              _tab == 'browse'
                  ? _filtered
                  : _tab == 'saved'
                      ? savedListings
                      : myListings,
              savedIds,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGrid(List<MarketplaceListing> listings, Set<int> savedIds) {
    if (listings.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.shopping_bag_outlined, size: 56, color: AppColors.ink3),
            const SizedBox(height: 12),
            Text(
              _tab == 'saved'
                  ? 'No saved listings yet'
                  : _tab == 'mine'
                      ? 'No listings posted yet'
                      : 'No listings found',
              style: AppTypography.titleMd.copyWith(color: AppColors.ink2),
            ),
            const SizedBox(height: 8),
            Text(
              _tab == 'browse' ? 'Try a different category' : 'Tap + to post your first item',
              style: AppTypography.bodySm.copyWith(color: AppColors.ink3),
            ),
          ],
        ),
      );
    }
    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.62,
      ),
      itemCount: listings.length,
      itemBuilder: (_, i) {
        final l = listings[i];
        return _ListingCard(
          listing: l,
          isSaved: savedIds.contains(l.id),
          onTap: () => context.go('/marketplace/item/${l.id}'),
          onSave: () => ref.read(appProvider.notifier).toggleSaved(l.id),
        );
      },
    );
  }

  Widget _vDiv() => Container(
        width: 1,
        height: 28,
        margin: const EdgeInsets.symmetric(horizontal: 12),
        color: AppColors.line,
      );
}

class _Stat extends StatelessWidget {
  final String value;
  final String label;
  const _Stat({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(value,
              style: AppTypography.display3.copyWith(
                  fontSize: 18, color: AppColors.navy)),
          Text(label,
              style: AppTypography.caption.copyWith(fontSize: 11)),
        ],
      ),
    );
  }
}

class _CatChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  const _CatChip({required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? AppColors.orange : AppColors.card,
          borderRadius: AppTheme.radiusPill,
          border: Border.all(
            color: selected ? AppColors.orange : AppColors.line,
          ),
        ),
        child: Text(
          label,
          style: AppTypography.bodySm.copyWith(
            fontWeight: FontWeight.w600,
            color: selected ? Colors.white : AppColors.ink,
          ),
        ),
      ),
    );
  }
}

class _ListingCard extends StatelessWidget {
  final MarketplaceListing listing;
  final bool isSaved;
  final VoidCallback onTap;
  final VoidCallback onSave;

  const _ListingCard({
    required this.listing,
    required this.isSaved,
    required this.onTap,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    final catColor = _catColors[listing.cat] ?? const Color(0xFFf5f5f5);
    final glyph = _catGlyphs[listing.cat] ?? '📦';
    final initials = listing.seller.split(' ').take(2).map((w) => w[0]).join();

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: AppTheme.radiusLg,
          boxShadow: [AppTheme.shadowSm],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image area
            Stack(
              children: [
                Container(
                  height: 130,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: catColor,
                    borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(22)),
                  ),
                  child: Center(
                    child: Text(glyph, style: const TextStyle(fontSize: 48)),
                  ),
                ),
                // Category chip
                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.5),
                      borderRadius: AppTheme.radiusPill,
                    ),
                    child: Text(listing.cat,
                        style: AppTypography.caption.copyWith(
                            color: Colors.white, fontSize: 10)),
                  ),
                ),
                // Heart
                Positioned(
                  top: 6,
                  right: 6,
                  child: GestureDetector(
                    onTap: onSave,
                    child: Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.9),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        isSaved ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                        color: isSaved ? AppColors.danger : AppColors.ink3,
                        size: 16,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            // Content
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(listing.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.bodyMd.copyWith(
                            fontWeight: FontWeight.w700, height: 1.3)),
                    const SizedBox(height: 4),
                    Text(
                      'EGP ${listing.price.round().toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]},')}',
                      style: AppTypography.display3.copyWith(
                          fontSize: 15, color: AppColors.danger),
                    ),
                    if (listing.negotiable)
                      Text('Open to offers',
                          style: AppTypography.caption.copyWith(fontSize: 10)),
                    const Spacer(),
                    Row(
                      children: [
                        Container(
                          width: 22,
                          height: 22,
                          decoration: BoxDecoration(
                            color: AppColors.navy,
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Text(initials,
                                style: AppTypography.caption.copyWith(
                                    color: Colors.white,
                                    fontSize: 9,
                                    fontWeight: FontWeight.w800)),
                          ),
                        ),
                        const SizedBox(width: 5),
                        Expanded(
                          child: Text(listing.seller,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTypography.caption.copyWith(fontSize: 10)),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
