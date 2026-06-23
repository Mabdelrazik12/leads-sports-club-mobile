import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import '../theme/colors.dart';
import '../theme/typography.dart';
import '../theme/theme.dart';
import '../widgets/app_widgets.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.navyInk,
        body: Stack(
          children: [
            // Full-screen radial gradient background
            Positioned.fill(
              child: Container(
                decoration: const BoxDecoration(
                  gradient: RadialGradient(
                    center: Alignment(0, -0.4),
                    radius: 1.5,
                    colors: [
                      Color(0xFF1A2A47),
                      Color(0xFF0A1322),
                    ],
                  ),
                ),
              ),
            ),
            // Subtle orange accent glow top-right
            Positioned(
              right: -60,
              top: -40,
              child: Container(
                width: 260,
                height: 260,
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    colors: [
                      AppColors.orange.withOpacity(0.12),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
            // Main content
            SafeArea(
              child: Column(
                children: [
                  // Language toggle pill — top right
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.08),
                            borderRadius: AppTheme.radiusPill,
                            border: Border.all(
                              color: Colors.white.withOpacity(0.12),
                              width: 1,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 14, vertical: 7),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.15),
                                  borderRadius: AppTheme.radiusPill,
                                ),
                                child: Text(
                                  'EN',
                                  style: AppTypography.bodySm.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 14, vertical: 7),
                                child: Text(
                                  'AR',
                                  style: AppTypography.bodySm.copyWith(
                                    color: Colors.white.withOpacity(0.5),
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Scrollable body
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 32),
                          // Center crest
                          const Center(
                            child: AppCrest(size: 72),
                          ),
                          const SizedBox(height: 20),
                          // Eyebrow in gold
                          const Center(
                            child: Eyebrow(
                              'Community of Champions',
                              color: AppColors.gold,
                            ),
                          ),
                          const SizedBox(height: 20),
                          // Hero headline
                          Text(
                            'Join the\nCommunity of\nChampions.',
                            style: AppTypography.hero.copyWith(
                              color: Colors.white,
                              fontSize: 44,
                              height: 1.05,
                            ),
                          ),
                          const SizedBox(height: 16),
                          // Subtitle
                          Text(
                            'Become a member and unlock world-class facilities, events, and a community built for champions.',
                            style: AppTypography.body.copyWith(
                              color: Colors.white.withOpacity(0.65),
                              height: 1.55,
                            ),
                          ),
                          const SizedBox(height: 32),
                          // Frosted glass value-prop card
                          ClipRRect(
                            borderRadius: AppTheme.radiusLg,
                            child: BackdropFilter(
                              filter:
                                  ImageFilter.blur(sigmaX: 16, sigmaY: 16),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.08),
                                  borderRadius: AppTheme.radiusLg,
                                  border: Border.all(
                                    color: Colors.white.withOpacity(0.12),
                                    width: 1,
                                  ),
                                ),
                                child: Column(
                                  children: [
                                    const _ValuePropRow(
                                      icon: Icons.shield_rounded,
                                      title: 'A community of champions',
                                      subtitle: 'Train, compete, belong',
                                    ),
                                    Divider(
                                      color: Colors.white.withOpacity(0.08),
                                      height: 1,
                                      thickness: 0.5,
                                    ),
                                    const _ValuePropRow(
                                      icon: Icons.star_rounded,
                                      title: 'Member privileges',
                                      subtitle: 'Facilities, events & priority',
                                    ),
                                    Divider(
                                      color: Colors.white.withOpacity(0.08),
                                      height: 1,
                                      thickness: 0.5,
                                    ),
                                    const _ValuePropRow(
                                      icon: Icons.phone_iphone_rounded,
                                      title: 'Fully digital',
                                      subtitle: 'Apply, pay & activate in-app',
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 32),
                          // Gold CTA
                          LeadsBtn(
                            label: 'Get Started',
                            variant: BtnVariant.gold,
                            onTap: () => context.go('/login'),
                          ),
                          const SizedBox(height: 12),
                          // Ghost white CTA
                          LeadsBtn(
                            label: 'Explore Club 360',
                            variant: BtnVariant.light,
                            onTap: () => context.go('/club360'),
                          ),
                          const SizedBox(height: 40),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Value Prop Row ───────────────────────────────────────────────────────────

class _ValuePropRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _ValuePropRow({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.orange.withOpacity(0.18),
              borderRadius: AppTheme.radiusSm,
            ),
            child: Icon(icon, color: AppColors.gold, size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTypography.bodyMd.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: AppTypography.bodySm.copyWith(
                    color: Colors.white.withOpacity(0.5),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
