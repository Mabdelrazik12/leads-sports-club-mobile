import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../theme/colors.dart';
import '../theme/typography.dart';
import '../theme/theme.dart';
import '../widgets/app_widgets.dart';
import '../data/mock_data.dart';

class HubScreen extends ConsumerStatefulWidget {
  const HubScreen({super.key});

  @override
  ConsumerState<HubScreen> createState() => _HubScreenState();
}

class _HubScreenState extends ConsumerState<HubScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Custom header
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 56, 20, 0),
            child: Row(
              children: [
                // Avatar
                Container(
                  width: 44,
                  height: 44,
                  decoration: const BoxDecoration(
                    color: AppColors.navy,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      MockData.guest.initials,
                      style: AppTypography.bodyMd.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Welcome, ${MockData.guest.first}',
                      style: AppTypography.titleMd,
                    ),
                    const SizedBox(height: 2),
                    const AppBadge('Guest', tone: BadgeTone.neutral, small: true),
                  ],
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.settings_outlined, color: AppColors.ink),
                  onPressed: () => context.go('/profile'),
                ),
                Stack(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.notifications_outlined, color: AppColors.ink),
                      onPressed: () => context.go('/notifications'),
                    ),
                    Positioned(
                      right: 10,
                      top: 10,
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: AppColors.orange,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Scrollable body
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1. Navy gradient hero card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [AppColors.navy2, AppColors.navyInk],
                      ),
                      borderRadius: AppTheme.radiusXl,
                    ),
                    child: Stack(
                      children: [
                        Positioned(
                          right: 0,
                          top: 0,
                          child: Opacity(
                            opacity: 0.15,
                            child: const AppCrest(size: 80, mono: true),
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Eyebrow(
                              'Your membership journey',
                              color: AppColors.gold,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Step 3 of 4',
                              style: AppTypography.display3.copyWith(
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              'Interview',
                              style: AppTypography.hero.copyWith(fontSize: 36),
                            ),
                            const SizedBox(height: 16),
                            // Journey dots
                            Row(
                              children: List.generate(4, (index) {
                                if (index > 0) {
                                  return Row(
                                    children: [
                                      const SizedBox(width: 8),
                                      _buildJourneyDot(index),
                                    ],
                                  );
                                }
                                return _buildJourneyDot(index);
                              }),
                            ),
                            const SizedBox(height: 20),
                            Row(
                              children: [
                                LeadsBtn(
                                  label: 'View Status',
                                  variant: BtnVariant.light,
                                  fullWidth: false,
                                  onTap: () => context.go('/dashboard'),
                                ),
                                const SizedBox(width: 12),
                                LeadsBtn(
                                  label: 'Interview Details',
                                  variant: BtnVariant.gold,
                                  fullWidth: false,
                                  onTap: () => context.go('/interview'),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 28),

                  // 3. Quick Access
                  Text('Quick Access', style: AppTypography.titleMd),
                  const SizedBox(height: 14),

                  // 4. 2x3 Grid
                  GridView(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 1.15,
                    ),
                    children: [
                      _buildModuleTile(
                        context,
                        icon: Icons.description_outlined,
                        iconBg: AppColors.infoBg,
                        iconColor: AppColors.info,
                        label: 'Apply',
                        onTap: () => context.go('/apply'),
                      ),
                      _buildModuleTile(
                        context,
                        icon: Icons.shield_outlined,
                        iconBg: AppColors.okBg,
                        iconColor: AppColors.ok,
                        label: 'Application Status',
                        onTap: () => context.go('/dashboard'),
                      ),
                      _buildModuleTile(
                        context,
                        icon: Icons.calendar_month_outlined,
                        iconBg: AppColors.warnBg,
                        iconColor: AppColors.warn,
                        label: 'Interview',
                        onTap: () => context.go('/interview'),
                      ),
                      _buildModuleTile(
                        context,
                        icon: Icons.credit_card_outlined,
                        iconBg: Color(0x1416243F),
                        iconColor: AppColors.navy,
                        label: 'Payment',
                        onTap: () => context.go('/payment'),
                      ),
                      _buildModuleTile(
                        context,
                        icon: Icons.star_outline_rounded,
                        iconBg: AppColors.bg,
                        iconColor: AppColors.ink3,
                        label: 'Membership Card',
                        locked: true,
                        onTap: () => context.go('/activation'),
                      ),
                      _buildModuleTile(
                        context,
                        icon: Icons.notifications_outlined,
                        iconBg: AppColors.dangerBg,
                        iconColor: AppColors.danger,
                        label: 'Notifications',
                        onTap: () => context.go('/notifications'),
                      ),
                    ],
                  ),

                  const SizedBox(height: 28),

                  // 6. Explore
                  Text('Explore', style: AppTypography.titleMd),
                  const SizedBox(height: 14),

                  // 7. Promo banner card 1
                  GestureDetector(
                    onTap: () => context.go('/reservations'),
                    child: Container(
                      height: 140,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [AppColors.navy, AppColors.navyInk],
                        ),
                        borderRadius: AppTheme.radiusXl,
                      ),
                      child: Stack(
                        children: [
                          Positioned(
                            right: -12,
                            bottom: -12,
                            child: Opacity(
                              opacity: 0.12,
                              child: const AppCrest(size: 90, mono: true),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Eyebrow(
                                  'NEW · FACILITIES',
                                  color: AppColors.gold,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Reserve a Court',
                                  style: AppTypography.display3.copyWith(
                                    color: Colors.white,
                                  ),
                                ),
                                Text(
                                  'Book pitches, courts & pools',
                                  style: AppTypography.bodySm.copyWith(
                                    color: Colors.white70,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Promo banner card 2
                  GestureDetector(
                    onTap: () => context.go('/marketplace'),
                    child: Container(
                      height: 140,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [AppColors.orange, AppColors.goldDeep],
                        ),
                        borderRadius: AppTheme.radiusXl,
                      ),
                      child: Stack(
                        children: [
                          Positioned(
                            right: 16,
                            bottom: -10,
                            child: Opacity(
                              opacity: 0.12,
                              child: const Icon(
                                Icons.local_offer_rounded,
                                size: 72,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Eyebrow(
                                  'NEW · COMMUNITY',
                                  color: Colors.white70,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Members Marketplace',
                                  style: AppTypography.display3.copyWith(
                                    color: Colors.white,
                                  ),
                                ),
                                Text(
                                  'Buy & sell within the club',
                                  style: AppTypography.bodySm.copyWith(
                                    color: Colors.white70,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // 9. Club 360 link
                  Center(
                    child: GestureDetector(
                      onTap: () => context.go('/club360'),
                      child: Text(
                        'Explore Club 360 →',
                        style: AppTypography.body.copyWith(
                          color: AppColors.orange,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildJourneyDot(int index) {
    if (index == 0 || index == 1) {
      // Done — filled 10px circle orange
      return Container(
        width: 10,
        height: 10,
        decoration: const BoxDecoration(
          color: AppColors.orange,
          shape: BoxShape.circle,
        ),
      );
    } else if (index == 2) {
      // Current — 12px ring orange
      return Container(
        width: 12,
        height: 12,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.orange, width: 2),
        ),
      );
    } else {
      // Todo — 8px circle white opacity 0.3
      return Container(
        width: 8,
        height: 8,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.3),
          shape: BoxShape.circle,
        ),
      );
    }
  }

  Widget _buildModuleTile(
    BuildContext context, {
    required IconData icon,
    required Color iconBg,
    required Color iconColor,
    required String label,
    required VoidCallback onTap,
    bool locked = false,
  }) {
    return LeadsCard(
      onTap: onTap,
      raised: false,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: AppTheme.radiusSm,
            ),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const Spacer(),
          Text(
            label,
            style: AppTypography.bodyMd.copyWith(fontWeight: FontWeight.w700),
          ),
          if (locked)
            Text(
              'Locked',
              style: AppTypography.caption.copyWith(color: AppColors.ink3),
            ),
        ],
      ),
    );
  }
}
