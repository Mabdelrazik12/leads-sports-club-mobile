import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../theme/colors.dart';
import '../theme/typography.dart';
import '../theme/theme.dart';
import '../widgets/app_widgets.dart';
import '../data/mock_data.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stages = MockData.stages;

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: LeadsAppBar(
        title: 'Application Status',
        trailing: const AppBadge('In Review', tone: BadgeTone.warn),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Application Timeline
            LeadsCard(
              raised: true,
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Eyebrow('Application Timeline'),
                  const SizedBox(height: 16),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: stages.length,
                    itemBuilder: (context, i) {
                      final stage = stages[i];
                      final isDone = stage.state == 'done';
                      final isCurrent = stage.state == 'current';
                      final isLast = i == stages.length - 1;

                      Widget statusIcon;
                      if (isDone) {
                        statusIcon = Container(
                          width: 32,
                          height: 32,
                          decoration: const BoxDecoration(
                            color: AppColors.okBg,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.check_circle_rounded,
                            color: AppColors.ok,
                            size: 20,
                          ),
                        );
                      } else if (isCurrent) {
                        statusIcon = Container(
                          width: 32,
                          height: 32,
                          decoration: const BoxDecoration(
                            color: AppColors.warnBg,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.radio_button_checked_rounded,
                            color: AppColors.orange,
                            size: 20,
                          ),
                        );
                      } else {
                        statusIcon = Container(
                          width: 32,
                          height: 32,
                          decoration: const BoxDecoration(
                            color: AppColors.bg2,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.radio_button_unchecked_rounded,
                            color: AppColors.ink3,
                            size: 20,
                          ),
                        );
                      }

                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 60,
                            child: Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: Text(
                                stage.date,
                                style: AppTypography.caption.copyWith(color: AppColors.ink3),
                                textAlign: TextAlign.right,
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Column(
                            children: [
                              statusIcon,
                              if (!isLast)
                                Container(
                                  width: 2,
                                  height: 52,
                                  color: isDone
                                      ? AppColors.ok.withOpacity(0.3)
                                      : AppColors.line,
                                ),
                            ],
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Padding(
                              padding: EdgeInsets.only(bottom: isLast ? 0 : 52),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(height: 4),
                                  Text(
                                    stage.label,
                                    style: AppTypography.bodyMd.copyWith(
                                      fontWeight: FontWeight.w700,
                                      color: isCurrent ? AppColors.orange : AppColors.ink,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(stage.note, style: AppTypography.caption),
                                ],
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Next Steps
            Text('Next Steps', style: AppTypography.titleMd),
            const SizedBox(height: 14),

            // Interview Card
            LeadsCard(
              onTap: () => context.go('/interview'),
              raised: false,
              border: Border.all(color: AppColors.orange.withOpacity(0.25)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: AppColors.warnBg,
                          borderRadius: AppTheme.radiusMd,
                        ),
                        child: const Icon(
                          Icons.calendar_month_rounded,
                          color: AppColors.orange,
                          size: 22,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Interview', style: AppTypography.titleSm),
                          Text(
                            'Friday 12 June, 11:30 AM',
                            style: AppTypography.bodyMd.copyWith(
                              color: AppColors.orange,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const Icon(Icons.chevron_right_rounded, color: AppColors.ink3),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // Payment Card
            LeadsCard(
              raised: false,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: AppColors.bg2,
                          borderRadius: AppTheme.radiusMd,
                        ),
                        child: const Icon(
                          Icons.credit_card_outlined,
                          color: AppColors.ink3,
                          size: 22,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Payment', style: AppTypography.titleSm),
                          Text(
                            'Awaiting interview',
                            style: AppTypography.bodyMd.copyWith(color: AppColors.ink3),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const Icon(Icons.chevron_right_rounded, color: AppColors.ink3),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // Documents Card
            LeadsCard(
              raised: false,
              border: Border.all(color: AppColors.ok.withOpacity(0.25)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: AppColors.okBg,
                          borderRadius: AppTheme.radiusMd,
                        ),
                        child: const Icon(
                          Icons.verified_outlined,
                          color: AppColors.ok,
                          size: 22,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Documents', style: AppTypography.titleSm),
                          Text(
                            'All verified ✓',
                            style: AppTypography.bodyMd.copyWith(
                              color: AppColors.ok,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox.shrink(),
                ],
              ),
            ),

            const SizedBox(height: 32),

            Center(
              child: GestureDetector(
                onTap: () {},
                child: Text(
                  'Contact membership office',
                  style: AppTypography.body.copyWith(
                    color: AppColors.info,
                    decoration: TextDecoration.underline,
                    decorationColor: AppColors.info,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
