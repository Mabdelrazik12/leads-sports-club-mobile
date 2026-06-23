import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../theme/colors.dart';
import '../theme/typography.dart';
import '../theme/theme.dart';
import '../widgets/app_widgets.dart';
import '../data/mock_data.dart';

class InstallmentChooseScreen extends ConsumerStatefulWidget {
  const InstallmentChooseScreen({super.key});

  @override
  ConsumerState<InstallmentChooseScreen> createState() =>
      _InstallmentChooseScreenState();
}

class _InstallmentChooseScreenState
    extends ConsumerState<InstallmentChooseScreen> {
  String _method = 'bank';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: LeadsAppBar(
        title: 'Pay Installment',
        onBack: () => context.pop(),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 120),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Installment context card ────────────────────────────────────
            const _InstallmentContextCard(),
            const SizedBox(height: 24),

            // ── Payment method selection ────────────────────────────────────
            Text('How would you like to pay?', style: AppTypography.titleMd),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _MethodCard(
                    selected: _method == 'bank',
                    icon: Icons.account_balance_rounded,
                    title: 'Bank Transfer',
                    subtitle: 'Transfer to club account',
                    onTap: () => setState(() => _method = 'bank'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _MethodCard(
                    selected: _method == 'online',
                    icon: Icons.credit_card_rounded,
                    title: 'Online Payment',
                    subtitle: 'Visa / Mastercard',
                    onTap: () => setState(() => _method = 'online'),
                    extra: Row(
                      children: [
                        _CardChip(
                            label: 'VISA', color: const Color(0xFF1A1F71)),
                        const SizedBox(width: 4),
                        _CardChip(
                            label: 'MC', color: const Color(0xFFEB001B)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            if (_method == 'online') ...[
              const SizedBox(height: 12),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  color: AppColors.infoBg,
                  borderRadius: AppTheme.radiusSm,
                ),
                child: Row(
                  children: [
                    const Icon(Icons.lock_rounded,
                        color: AppColors.info, size: 16),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'You will be redirected to a secure payment gateway',
                        style: AppTypography.bodySm
                            .copyWith(color: AppColors.info),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
      bottomNavigationBar: LeadsActionBar(
        children: [
          LeadsBtn(
            label: 'Continue',
            variant: BtnVariant.primary,
            iconRight: const Icon(Icons.arrow_forward_rounded,
                color: Colors.white, size: 18),
            onTap: () {
              if (_method == 'bank') {
                context.go('/installment');
              } else {
                context.go('/installment-online');
              }
            },
          ),
        ],
      ),
    );
  }
}

// ── Shared context card (same style as installment_screen) ─────────────────────
class _InstallmentContextCard extends StatelessWidget {
  const _InstallmentContextCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.navy2, AppColors.navyInk],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: AppTheme.radiusXl,
        boxShadow: [AppTheme.shadowMd],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Eyebrow('Installment 2 of 6', color: AppColors.gold),
          const SizedBox(height: 8),
          Text(
            'EGP 10,000',
            style: AppTypography.displayFont.copyWith(
              fontSize: 38,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              const Icon(Icons.calendar_today_rounded,
                  color: Colors.white54, size: 14),
              const SizedBox(width: 6),
              Text(
                'Due 20 Jul 2026',
                style: AppTypography.bodyMd.copyWith(color: Colors.white60),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MethodCard extends StatelessWidget {
  final bool selected;
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final Widget? extra;

  const _MethodCard({
    required this.selected,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.extra,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: AppTheme.radiusLg,
          border: Border.all(
            color: selected ? AppColors.orange : AppColors.line,
            width: selected ? 2 : 1,
          ),
          boxShadow: [AppTheme.shadowSm],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: selected
                    ? AppColors.orange.withOpacity(0.1)
                    : AppColors.bg,
                borderRadius: AppTheme.radiusSm,
              ),
              child: Icon(
                icon,
                color: selected ? AppColors.orange : AppColors.ink3,
                size: 20,
              ),
            ),
            const SizedBox(height: 10),
            Text(title,
                style: AppTypography.titleSm.copyWith(
                  color: selected ? AppColors.ink : AppColors.ink2,
                )),
            const SizedBox(height: 2),
            Text(subtitle,
                style: AppTypography.caption.copyWith(color: AppColors.ink3)),
            if (extra != null) ...[
              const SizedBox(height: 8),
              extra!,
            ],
          ],
        ),
      ),
    );
  }
}

class _CardChip extends StatelessWidget {
  final String label;
  final Color color;

  const _CardChip({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color,
        borderRadius: AppTheme.radiusSm,
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 9,
          fontWeight: FontWeight.w800,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}
