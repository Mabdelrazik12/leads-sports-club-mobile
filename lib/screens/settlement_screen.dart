import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../theme/colors.dart';
import '../theme/typography.dart';
import '../theme/theme.dart';
import '../widgets/app_widgets.dart';
import '../data/mock_data.dart';

class SettlementScreen extends ConsumerWidget {
  const SettlementScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final installments = MockData.installments;

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: LeadsAppBar(
        title: 'Settlement Schedule',
        onBack: () => context.pop(),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Plan overview hero card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.navy2, AppColors.navyInk],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: AppTheme.radiusXl,
                boxShadow: const [AppTheme.shadowLg],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Eyebrow('INSTALLMENT PLAN', color: Colors.white70),
                  const SizedBox(height: 10),
                  Text(
                    'EGP 60,000 total',
                    style: AppTypography.display2.copyWith(color: Colors.white),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Text(
                        'EGP 10,000 settled',
                        style: AppTypography.bodySm.copyWith(
                          color: Colors.white70,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Container(
                          width: 4,
                          height: 4,
                          decoration: const BoxDecoration(
                            color: Colors.white38,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                      Text(
                        '5 remaining',
                        style: AppTypography.bodySm.copyWith(
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            Text('INSTALLMENTS', style: AppTypography.eyebrow),

            const SizedBox(height: 12),

            // Installment list
            ...installments.map((item) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _InstallmentCard(item: item),
                )),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class _InstallmentCard extends StatelessWidget {
  final dynamic item;

  const _InstallmentCard({required this.item});

  @override
  Widget build(BuildContext context) {
    final isApproved = item.status == 'approved';
    final isDue = item.status == 'due';

    return Container(
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: AppTheme.radiusLg,
        border: isDue
            ? const Border(
                left: BorderSide(color: AppColors.orange, width: 4),
              )
            : null,
        boxShadow: const [AppTheme.shadowSm],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Circle badge with installment number
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: isApproved
                        ? AppColors.okBg
                        : isDue
                            ? AppColors.warnBg
                            : AppColors.bg,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      '${item.n}',
                      style: AppTypography.bodySm.copyWith(
                        fontWeight: FontWeight.w800,
                        color: isApproved
                            ? AppColors.ok
                            : isDue
                                ? AppColors.warn
                                : AppColors.ink3,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'EGP ${item.amount.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]},')}',
                    style: AppTypography.titleMd.copyWith(color: AppColors.ink),
                  ),
                ),
                // Status badge
                if (isApproved)
                  const AppBadge(label: 'Paid ✓', tone: BadgeTone.ok)
                else if (isDue)
                  const AppBadge(label: 'DUE', tone: BadgeTone.warn)
                else
                  const AppBadge(label: 'Upcoming', tone: BadgeTone.neutral),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Due: ${item.due}',
              style: AppTypography.bodySm.copyWith(color: AppColors.ink3),
            ),
            if (isApproved && item.paidOn != null) ...[
              const SizedBox(height: 4),
              Text(
                'Paid on: ${item.paidOn}',
                style: AppTypography.caption.copyWith(color: AppColors.ok),
              ),
            ],
            if (isDue) ...[
              const SizedBox(height: 12),
              LeadsBtn(
                label: 'Pay Now',
                variant: BtnVariant.primary,
                height: 46,
                onTap: () => context.go('/installment-choose'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
