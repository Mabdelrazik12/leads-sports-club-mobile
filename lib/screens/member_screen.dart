import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../theme/colors.dart';
import '../theme/typography.dart';
import '../theme/theme.dart';
import '../widgets/app_widgets.dart';
import '../data/mock_data.dart';

class MemberScreen extends ConsumerWidget {
  const MemberScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final member = MockData.member;

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              // Custom header
              Row(
                children: [
                  // Left: avatar + name
                  Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: const BoxDecoration(
                          color: AppColors.navy,
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Text(
                            'KH',
                            style: AppTypography.uiFont.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: 15,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Full Member',
                            style: AppTypography.caption.copyWith(
                              color: AppColors.ink3,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            'Karim Hassan',
                            style: AppTypography.titleMd.copyWith(
                              color: AppColors.ink,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const Spacer(),
                  // Right: icons
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.settings_outlined,
                            color: AppColors.ink2, size: 22),
                        onPressed: () => context.go('/profile'),
                        tooltip: 'Settings',
                      ),
                      IconButton(
                        icon: const Icon(Icons.notifications_outlined,
                            color: AppColors.ink2, size: 22),
                        onPressed: () => context.go('/notifications'),
                        tooltip: 'Notifications',
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // Member card
              MemberCard(
                name: member.name,
                tier: member.tier,
                memberId: member.id,
                since: member.since,
              ),

              const SizedBox(height: 20),

              // Settlement progress card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: AppTheme.radiusLg,
                  boxShadow: const [AppTheme.shadowSm],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Settlement Progress',
                          style: AppTypography.titleMd,
                        ),
                        const AppBadge(label: '5 remaining', tone: BadgeTone.warn),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'EGP 50,000 remaining',
                      style: AppTypography.display3.copyWith(
                        color: AppColors.orange,
                      ),
                    ),
                    const SizedBox(height: 14),
                    // 6 segment progress bar
                    Row(
                      children: [
                        // Segment 1: paid (green)
                        Expanded(
                          child: Container(
                            height: 10,
                            decoration: BoxDecoration(
                              color: AppColors.ok,
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(99),
                                bottomLeft: Radius.circular(99),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 3),
                        // Segment 2: due (orange)
                        Expanded(
                          child: Container(
                            height: 10,
                            color: AppColors.orange,
                          ),
                        ),
                        const SizedBox(width: 3),
                        // Segments 3-6: upcoming (gray)
                        Expanded(
                          child: Container(
                            height: 10,
                            color: AppColors.ink3.withOpacity(0.3),
                          ),
                        ),
                        const SizedBox(width: 3),
                        Expanded(
                          child: Container(
                            height: 10,
                            color: AppColors.ink3.withOpacity(0.3),
                          ),
                        ),
                        const SizedBox(width: 3),
                        Expanded(
                          child: Container(
                            height: 10,
                            color: AppColors.ink3.withOpacity(0.3),
                          ),
                        ),
                        const SizedBox(width: 3),
                        Expanded(
                          child: Container(
                            height: 10,
                            decoration: BoxDecoration(
                              color: AppColors.ink3.withOpacity(0.3),
                              borderRadius: const BorderRadius.only(
                                topRight: Radius.circular(99),
                                bottomRight: Radius.circular(99),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Next due: 20 Jul 2026 · EGP 10,000',
                      style: AppTypography.bodySm.copyWith(
                        color: AppColors.ink3,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: LeadsBtn(
                            label: 'Pay Now',
                            variant: BtnVariant.primary,
                            onTap: () => context.go('/installment-choose'),
                            height: 46,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: LeadsBtn(
                            label: 'View Schedule',
                            variant: BtnVariant.outline,
                            onTap: () => context.go('/settlement'),
                            height: 46,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              Text(
                'QUICK ACTIONS',
                style: AppTypography.eyebrow,
              ),

              const SizedBox(height: 12),

              // 2x2 Quick Action grid
              GridView.count(
                crossAxisCount: 2,
                childAspectRatio: 1.15,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  _QuickTile(
                    icon: Icons.credit_card,
                    label: 'Digital Card',
                    onTap: () => context.go('/activation'),
                  ),
                  _QuickTile(
                    icon: Icons.calendar_month,
                    label: 'Schedule',
                    onTap: () => context.go('/settlement'),
                  ),
                  _QuickTile(
                    icon: Icons.notifications_outlined,
                    label: 'Notifications',
                    onTap: () => context.go('/notifications'),
                  ),
                  _QuickTile(
                    icon: Icons.explore_outlined,
                    label: 'Club 360',
                    onTap: () => context.go('/club360'),
                  ),
                ],
              ),

              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuickTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _QuickTile({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return LeadsCard(
      onTap: onTap,
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(
              color: AppColors.navy,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: Colors.white, size: 20),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: AppTypography.bodySm.copyWith(
              fontWeight: FontWeight.w700,
              color: AppColors.ink,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
