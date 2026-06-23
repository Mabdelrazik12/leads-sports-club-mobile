import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../theme/colors.dart';
import '../theme/typography.dart';
import '../theme/theme.dart';
import '../widgets/app_widgets.dart';
import '../data/mock_data.dart';

class InstallmentScreen extends ConsumerWidget {
  const InstallmentScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bank = MockData.bank;
    final txRefCtrl = TextEditingController();
    final dateCtrl = TextEditingController();
    final notesCtrl = TextEditingController();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: LeadsAppBar(
        title: 'Confirm Payment',
        onBack: () => context.go('/member'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 120),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Installment context card ────────────────────────────────────
            const _InstallmentContextCard(),
            const SizedBox(height: 20),

            // ── Bank details ────────────────────────────────────────────────
            LeadsCard(
              padding: const EdgeInsets.fromLTRB(18, 18, 18, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Transfer to', style: AppTypography.titleMd),
                  const SizedBox(height: 4),
                  Text(
                    'Copy any field to transfer',
                    style: AppTypography.bodySm.copyWith(color: AppColors.ink3),
                  ),
                  const SizedBox(height: 8),
                  const Divider(color: AppColors.line, height: 1),
                  CopyRow(label: 'Beneficiary', value: bank.beneficiary),
                  const Divider(color: AppColors.line, height: 1),
                  CopyRow(label: 'Bank', value: bank.bank),
                  const Divider(color: AppColors.line, height: 1),
                  CopyRow(label: 'IBAN', value: bank.iban),
                  const Divider(color: AppColors.line, height: 1),
                  CopyRow(label: 'Account Number', value: bank.account),
                  const Divider(color: AppColors.line, height: 1),
                  CopyRow(label: 'SWIFT / BIC', value: bank.swift),
                  const Divider(color: AppColors.line, height: 1),
                  CopyRow(label: 'Reference', value: bank.ref),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // ── Upload receipt ──────────────────────────────────────────────
            UploadTile(
              label: 'Payment Receipt / Proof of Transfer',
              hint: 'JPG, PNG or PDF · tap to upload',
            ),
            const SizedBox(height: 20),

            // ── Fields ─────────────────────────────────────────────────────
            LeadsField(
              label: 'Transaction Reference',
              placeholder: 'e.g. TXN-2026-09821',
              controller: txRefCtrl,
            ),
            const SizedBox(height: 14),
            LeadsField(
              label: 'Transfer Date',
              placeholder: 'DD / MM / YYYY',
              controller: dateCtrl,
              prefixIcon: const Icon(Icons.calendar_today_rounded,
                  color: AppColors.ink3, size: 16),
            ),
            const SizedBox(height: 14),
            LeadsField(
              label: 'Notes',
              placeholder: 'Any additional information (optional)',
              controller: notesCtrl,
              optional: true,
              maxLines: 3,
            ),
            const SizedBox(height: 20),

            // ── Warning banner ──────────────────────────────────────────────
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.warnBg,
                borderRadius: AppTheme.radiusMd,
                border: Border.all(
                  color: AppColors.warn.withOpacity(0.3),
                  width: 1,
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.hourglass_top_rounded,
                      color: AppColors.warn, size: 18),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Your membership activation is pending staff approval after proof submission.',
                      style: AppTypography.bodySm.copyWith(
                        color: AppColors.warn,
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: LeadsActionBar(
        children: [
          LeadsBtn(
            label: 'Submit Proof',
            variant: BtnVariant.primary,
            icon: const Icon(Icons.upload_rounded, color: Colors.white, size: 18),
            onTap: () => context.go('/pending'),
          ),
        ],
      ),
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
