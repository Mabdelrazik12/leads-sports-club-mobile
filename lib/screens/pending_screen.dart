import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../theme/colors.dart';
import '../theme/typography.dart';
import '../theme/theme.dart';
import '../widgets/app_widgets.dart';
import '../data/mock_data.dart';

class PendingScreen extends ConsumerWidget {
  const PendingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: LeadsAppBar(
        title: '',
        onBack: () => context.go('/hub'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // ── Icon ───────────────────────────────────────────────────────
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: AppColors.warnBg,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.orange.withOpacity(0.15),
                      blurRadius: 30,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.schedule_rounded,
                  color: AppColors.orange,
                  size: 52,
                ),
              ),
              const SizedBox(height: 28),

              // ── Heading ───────────────────────────────────────────────────
              Text(
                'Submitted for Review',
                style: AppTypography.display3.copyWith(
                  color: AppColors.ink,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),

              // ── Subtitle ──────────────────────────────────────────────────
              Text(
                'Your proof of payment has been submitted. Our membership team will review it within 2 business days and notify you once your installment is confirmed.',
                style: AppTypography.body.copyWith(
                  color: AppColors.ink2,
                  height: 1.6,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),

              // ── Status badge ──────────────────────────────────────────────
              const AppBadge(
                label: 'Pending Staff Review',
                tone: BadgeTone.warn,
                icon: Icon(Icons.hourglass_empty_rounded, size: 12, color: AppColors.warn),
              ),
              const SizedBox(height: 40),

              // ── Info card ─────────────────────────────────────────────────
              LeadsCard(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppColors.infoBg,
                        borderRadius: AppTheme.radiusSm,
                      ),
                      child: const Icon(
                        Icons.notifications_outlined,
                        color: AppColors.info,
                        size: 18,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "We'll notify you",
                            style: AppTypography.titleSm,
                          ),
                          Text(
                            'You will receive a notification once your proof is approved or if any action is needed.',
                            style: AppTypography.bodySm.copyWith(
                              color: AppColors.ink3,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              // ── Buttons ───────────────────────────────────────────────────
              LeadsBtn(
                label: 'Preview Activation (Demo)',
                variant: BtnVariant.gold,
                icon: const Icon(Icons.auto_awesome_rounded,
                    color: Colors.white, size: 16),
                onTap: () => context.go('/activation'),
              ),
              const SizedBox(height: 12),
              LeadsBtn(
                label: 'Back to Home',
                variant: BtnVariant.outline,
                onTap: () => context.go('/hub'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
