import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../theme/colors.dart';
import '../theme/typography.dart';
import '../theme/theme.dart';
import '../widgets/app_widgets.dart';
import '../data/mock_data.dart';

class InstallmentOnlineScreen extends ConsumerStatefulWidget {
  const InstallmentOnlineScreen({super.key});

  @override
  ConsumerState<InstallmentOnlineScreen> createState() =>
      _InstallmentOnlineScreenState();
}

class _InstallmentOnlineScreenState
    extends ConsumerState<InstallmentOnlineScreen>
    with SingleTickerProviderStateMixin {
  bool _success = false;
  late AnimationController _checkCtrl;
  late Animation<double> _checkScale;

  @override
  void initState() {
    super.initState();
    _checkCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _checkScale = CurvedAnimation(parent: _checkCtrl, curve: Curves.elasticOut);

    // Simulate processing → success after 2.5s
    Future.delayed(const Duration(milliseconds: 2500), () {
      if (mounted) {
        setState(() => _success = true);
        _checkCtrl.forward();
      }
    });
  }

  @override
  void dispose() {
    _checkCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: LeadsAppBar(
        title: 'Online Payment',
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

            // ── Processing / Success state ──────────────────────────────────
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 400),
              child: _success ? _SuccessContent(checkScale: _checkScale) : _ProcessingContent(),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _success
          ? LeadsActionBar(
              children: [
                LeadsBtn(
                  label: 'View Schedule',
                  variant: BtnVariant.primary,
                  onTap: () => context.go('/settlement'),
                ),
                LeadsBtn(
                  label: 'Back to Dashboard',
                  variant: BtnVariant.outline,
                  onTap: () => context.go('/member'),
                ),
              ],
            )
          : null,
    );
  }
}

class _ProcessingContent extends StatelessWidget {
  const _ProcessingContent();

  @override
  Widget build(BuildContext context) {
    return LeadsCard(
      key: const ValueKey('processing'),
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
      child: Column(
        children: [
          const SizedBox(
            width: 48,
            height: 48,
            child: CircularProgressIndicator(
              color: AppColors.orange,
              strokeWidth: 3,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Redirecting to payment gateway...',
            style: AppTypography.titleMd,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            'Please do not close this screen. Your transaction is being securely processed.',
            style: AppTypography.bodySm.copyWith(
              color: AppColors.ink3,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.infoBg,
              borderRadius: AppTheme.radiusSm,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.lock_rounded, color: AppColors.info, size: 14),
                const SizedBox(width: 6),
                Text(
                  'Secured by 256-bit SSL encryption',
                  style: AppTypography.caption.copyWith(color: AppColors.info),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SuccessContent extends StatelessWidget {
  final Animation<double> checkScale;

  const _SuccessContent({required this.checkScale});

  @override
  Widget build(BuildContext context) {
    return Column(
      key: const ValueKey('success'),
      children: [
        // Green check circle
        ScaleTransition(
          scale: checkScale,
          child: Container(
            width: 80,
            height: 80,
            decoration: const BoxDecoration(
              color: AppColors.okBg,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.check_circle_rounded,
              color: AppColors.ok,
              size: 48,
            ),
          ),
        ),
        const SizedBox(height: 20),
        Text(
          'Payment Successful!',
          style: AppTypography.display3.copyWith(color: AppColors.ok),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 6),
        Text(
          'Your installment has been confirmed and your payment receipt is ready.',
          style: AppTypography.body.copyWith(
            color: AppColors.ink2,
            height: 1.5,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),

        // Receipt card
        LeadsCard(
          raised: true,
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              _ReceiptRow(label: 'Amount', value: 'EGP 10,000'),
              const Divider(color: AppColors.line, height: 20),
              _ReceiptRow(label: 'Reference', value: 'LSC-PAY-2026-002'),
              const Divider(color: AppColors.line, height: 20),
              _ReceiptRow(
                label: 'Status',
                value: 'Confirmed',
                valueColor: AppColors.ok,
                badge: const AppBadge(label: 'Confirmed', tone: BadgeTone.ok),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ReceiptRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;
  final Widget? badge;

  const _ReceiptRow({
    required this.label,
    required this.value,
    this.valueColor,
    this.badge,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: AppTypography.bodyMd.copyWith(color: AppColors.ink3)),
        if (badge != null)
          badge!
        else
          Text(
            value,
            style: AppTypography.bodyMd.copyWith(
              fontWeight: FontWeight.w700,
              color: valueColor ?? AppColors.ink,
            ),
          ),
      ],
    );
  }
}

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
