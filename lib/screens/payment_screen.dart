import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../theme/colors.dart';
import '../theme/typography.dart';
import '../theme/theme.dart';
import '../widgets/app_widgets.dart';
import '../data/mock_data.dart';

class PaymentScreen extends ConsumerStatefulWidget {
  const PaymentScreen({super.key});

  @override
  ConsumerState<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends ConsumerState<PaymentScreen> {
  String _plan = 'installment';
  String _method = 'bank';
  bool _loading = false;

  final _installments = MockData.installments;
  final _fee = MockData.fee;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: LeadsAppBar(
        title: 'Payment',
        onBack: () => context.pop(),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 120),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Fee summary hero ────────────────────────────────────────────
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
                boxShadow: [AppTheme.shadowLg],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Eyebrow('Total Membership Fee', color: AppColors.gold),
                  const SizedBox(height: 10),
                  Text(
                    'EGP ${_fee.total.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]},')}',
                    style: AppTypography.displayFont.copyWith(
                      fontSize: 42,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Egyptian Pound — ${_fee.installmentCount} installments available',
                    style: AppTypography.bodySm.copyWith(color: Colors.white54),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // ── Plan selection ──────────────────────────────────────────────
            Text('Choose a payment plan', style: AppTypography.titleMd),
            const SizedBox(height: 12),
            _PlanCard(
              selected: _plan == 'full',
              title: 'Full Payment',
              subtitle: 'EGP 60,000 — one time',
              badge: AppBadge(label: 'Save 0% · Best value', tone: BadgeTone.ok),
              onTap: () => setState(() => _plan = 'full'),
            ),
            const SizedBox(height: 10),
            _PlanCard(
              selected: _plan == 'installment',
              title: 'Installment Plan',
              subtitle: '6 × EGP 10,000 · Monthly',
              badge: null,
              onTap: () => setState(() => _plan = 'installment'),
              expanded: _plan == 'installment',
              expandedChild: _InstallmentExpanded(installments: _installments),
            ),
            const SizedBox(height: 24),

            // ── Payment method ──────────────────────────────────────────────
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
                    extra: _method == 'online'
                        ? null
                        : Row(
                            children: [
                              _CardChip(label: 'VISA', color: const Color(0xFF1A1F71)),
                              const SizedBox(width: 4),
                              _CardChip(label: 'MC', color: const Color(0xFFEB001B)),
                            ],
                          ),
                  ),
                ),
              ],
            ),
            if (_method == 'online') ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  color: AppColors.infoBg,
                  borderRadius: AppTheme.radiusSm,
                ),
                child: Row(
                  children: [
                    const Icon(Icons.lock_rounded, color: AppColors.info, size: 16),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'You will be redirected to a secure payment gateway',
                        style: AppTypography.bodySm.copyWith(color: AppColors.info),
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
          if (_loading)
            const Center(child: CircularProgressIndicator(color: AppColors.orange))
          else
            LeadsBtn(
              label: _method == 'bank' ? 'Confirm and Transfer Details' : 'Pay Securely',
              variant: _method == 'bank' ? BtnVariant.primary : BtnVariant.gold,
              icon: Icon(
                _method == 'bank' ? Icons.send_rounded : Icons.lock_rounded,
                color: Colors.white,
                size: 18,
              ),
              onTap: () async {
                if (_method == 'bank') {
                  context.go('/installment');
                } else {
                  setState(() => _loading = true);
                  await Future.delayed(const Duration(seconds: 2));
                  if (mounted) {
                    setState(() => _loading = false);
                    context.go('/activation');
                  }
                }
              },
            ),
        ],
      ),
    );
  }
}

class _PlanCard extends StatelessWidget {
  final bool selected;
  final String title;
  final String subtitle;
  final AppBadge? badge;
  final VoidCallback onTap;
  final bool expanded;
  final Widget? expandedChild;

  const _PlanCard({
    required this.selected,
    required this.title,
    required this.subtitle,
    required this.badge,
    required this.onTap,
    this.expanded = false,
    this.expandedChild,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(16),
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
            Row(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: selected ? AppColors.orange : AppColors.ink3,
                      width: 2,
                    ),
                    color: selected ? AppColors.orange : Colors.transparent,
                  ),
                  child: selected
                      ? const Icon(Icons.check, color: Colors.white, size: 12)
                      : null,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: AppTypography.titleMd),
                      Text(subtitle,
                          style: AppTypography.bodySm.copyWith(color: AppColors.ink2)),
                    ],
                  ),
                ),
                if (badge != null) badge!,
              ],
            ),
            if (expanded && expandedChild != null) ...[
              const SizedBox(height: 14),
              const Divider(color: AppColors.line, height: 1),
              const SizedBox(height: 14),
              expandedChild!,
            ],
          ],
        ),
      ),
    );
  }
}

class _InstallmentExpanded extends StatelessWidget {
  final List installments;

  const _InstallmentExpanded({required this.installments});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: AppColors.warnBg,
            borderRadius: AppTheme.radiusSm,
          ),
          child: Row(
            children: [
              const Icon(Icons.warning_amber_rounded, color: AppColors.warn, size: 14),
              const SizedBox(width: 8),
              Text(
                'First installment due 20 Jun 2026',
                style: AppTypography.bodySm.copyWith(color: AppColors.warn),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        ...installments.take(6).map((inst) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: AppColors.navy.withOpacity(0.08),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        '${inst.n}',
                        style: AppTypography.caption.copyWith(
                          color: AppColors.navy,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      inst.due,
                      style: AppTypography.bodyMd.copyWith(color: AppColors.ink2),
                    ),
                  ),
                  Text(
                    'EGP ${inst.amount.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]},')}',
                    style: AppTypography.bodyMd.copyWith(fontWeight: FontWeight.w700),
                  ),
                ],
              ),
            )),
      ],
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
