import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../theme/colors.dart';
import '../theme/typography.dart';
import '../theme/theme.dart';
import '../widgets/app_widgets.dart';
import '../data/mock_data.dart';

class Club360Screen extends ConsumerWidget {
  const Club360Screen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final venues = _venueData();

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: LeadsAppBar(
        title: 'Club 360',
        onBack: () => context.pop(),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
        children: [
          for (int i = 0; i < venues.length; i++) ...[
            _VenueCard(venue: venues[i]),
            if (i < venues.length - 1) const SizedBox(height: 16),
          ],
        ],
      ),
    );
  }

  List<_VenueData> _venueData() {
    final items = MockData.club360;
    return [
      _VenueData(
        title: items[0].title,
        tag: items[0].tag,
        subtitle: items[0].sub,
        scenes: items[0].scenes ?? 0,
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF1E3257), Color(0xFF0C1626)],
        ),
      ),
      _VenueData(
        title: items[1].title,
        tag: items[1].tag,
        subtitle: items[1].sub,
        scenes: items[1].scenes ?? 0,
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF16243F), Color(0xFF0C1626)],
        ),
      ),
      _VenueData(
        title: items[2].title,
        tag: items[2].tag,
        subtitle: items[2].sub,
        scenes: items[2].scenes ?? 0,
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFE8772E), Color(0xFFC8601C)],
        ),
      ),
      _VenueData(
        title: items[3].title,
        tag: items[3].tag,
        subtitle: items[3].sub,
        scenes: items[3].scenes ?? 0,
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFC8601C), Color(0xFF8B3E0A)],
        ),
      ),
      _VenueData(
        title: items[4].title,
        tag: items[4].tag,
        subtitle: items[4].sub,
        scenes: items[4].scenes ?? 0,
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0C1626), Color(0xFF050B13)],
        ),
      ),
    ];
  }
}

class _VenueData {
  final String title;
  final String tag;
  final String? subtitle;
  final int scenes;
  final LinearGradient gradient;

  const _VenueData({
    required this.title,
    required this.tag,
    this.subtitle,
    required this.scenes,
    required this.gradient,
  });
}

class _VenueCard extends StatelessWidget {
  final _VenueData venue;

  const _VenueCard({required this.venue});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        height: 160,
        decoration: BoxDecoration(
          gradient: venue.gradient,
          borderRadius: AppTheme.radiusXl,
          boxShadow: const [AppTheme.shadowMd],
        ),
        child: Stack(
          children: [
            Positioned(
              right: 12,
              top: 12,
              child: Opacity(
                opacity: 0.18,
                child: const AppCrest(size: 72, mono: true),
              ),
            ),
            Positioned.fill(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Top row: tag badge + scenes badge
                    Row(
                      children: [
                        _TagBadge(label: venue.tag),
                        if (venue.scenes > 0) ...[
                          const SizedBox(width: 8),
                          _ScenesBadge(count: venue.scenes),
                        ],
                      ],
                    ),
                    // Bottom: title + subtitle
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          venue.title,
                          style: AppTypography.display3.copyWith(
                            color: Colors.white,
                            fontSize: 20,
                          ),
                        ),
                        if (venue.subtitle != null && venue.subtitle!.isNotEmpty)
                          Text(
                            venue.subtitle!,
                            style: AppTypography.bodySm.copyWith(
                              color: Colors.white70,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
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

class _TagBadge extends StatelessWidget {
  final String label;

  const _TagBadge({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: AppTheme.radiusPill,
        border: Border.all(
          color: Colors.white.withOpacity(0.3),
        ),
      ),
      child: Text(
        label,
        style: AppTypography.caption.copyWith(
          color: Colors.white,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}

class _ScenesBadge extends StatelessWidget {
  final int count;

  const _ScenesBadge({required this.count});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.gold.withOpacity(0.9),
        borderRadius: AppTheme.radiusPill,
      ),
      child: Text(
        '$count scenes',
        style: AppTypography.caption.copyWith(
          color: Colors.white,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
