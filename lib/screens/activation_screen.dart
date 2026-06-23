import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../theme/colors.dart';
import '../theme/typography.dart';
import '../theme/theme.dart';
import '../widgets/app_widgets.dart';
import '../data/mock_data.dart';

class ActivationScreen extends ConsumerStatefulWidget {
  const ActivationScreen({super.key});

  @override
  ConsumerState<ActivationScreen> createState() => _ActivationScreenState();
}

class _ActivationScreenState extends ConsumerState<ActivationScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _entranceCtrl;
  late Animation<double> _fadeIn;
  late Animation<Offset> _slideUp;
  late Animation<double> _cardScale;

  final _member = MockData.member;
  final PageController _familyPageCtrl = PageController();
  int _familyPage = 0;

  @override
  void initState() {
    super.initState();
    _entranceCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _fadeIn = CurvedAnimation(
      parent: _entranceCtrl,
      curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
    );
    _slideUp = Tween<Offset>(
      begin: const Offset(0, 0.12),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _entranceCtrl,
      curve: const Interval(0.0, 0.7, curve: Curves.easeOut),
    ));
    _cardScale = Tween<double>(begin: 0.92, end: 1.0).animate(
      CurvedAnimation(
        parent: _entranceCtrl,
        curve: const Interval(0.2, 0.8, curve: Curves.elasticOut),
      ),
    );

    _entranceCtrl.forward();
  }

  @override
  void dispose() {
    _entranceCtrl.dispose();
    _familyPageCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isFamily = _member.plan.toLowerCase() == 'family';
    final family = _member.family;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        extendBody: true,
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [AppColors.navy2, AppColors.navyInk],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: SafeArea(
            bottom: false,
            child: Column(
              children: [
                // ── Top nav area ──────────────────────────────────────────
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () => context.pop(),
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.1),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.arrow_back_ios_new_rounded,
                              color: Colors.white, size: 18),
                        ),
                      ),
                    ],
                  ),
                ),

                // ── Scrollable content ─────────────────────────────────────
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 140),
                    child: FadeTransition(
                      opacity: _fadeIn,
                      child: SlideTransition(
                        position: _slideUp,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Eyebrow
                            const Eyebrow(
                              'Membership Activated',
                              color: AppColors.gold,
                            ),
                            const SizedBox(height: 10),

                            // Headline
                            Text(
                              'Welcome\nto the Club!',
                              style: AppTypography.display1.copyWith(
                                color: Colors.white,
                                height: 1.1,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Your membership is confirmed and active. Your digital card is ready below.',
                              style: AppTypography.body.copyWith(
                                color: Colors.white60,
                                height: 1.5,
                              ),
                            ),
                            const SizedBox(height: 28),

                            // ── Primary member card ───────────────────────
                            ScaleTransition(
                              scale: _cardScale,
                              child: MemberCard(
                                name: _member.name,
                                tier: _member.tier,
                                memberId: _member.id,
                                since: _member.since,
                              ),
                            ),
                            const SizedBox(height: 24),

                            // ── Family cards ──────────────────────────────
                            if (isFamily && family.isNotEmpty) ...[
                              Row(
                                children: [
                                  Text(
                                    'Family Cards',
                                    style: AppTypography.titleMd.copyWith(
                                      color: Colors.white,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  AppBadge(
                                    label: '${family.length}',
                                    tone: BadgeTone.gold,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              SizedBox(
                                height: 196,
                                child: PageView.builder(
                                  controller: _familyPageCtrl,
                                  itemCount: family.length,
                                  onPageChanged: (i) =>
                                      setState(() => _familyPage = i),
                                  itemBuilder: (_, i) {
                                    final fm = family[i];
                                    return Padding(
                                      padding: const EdgeInsets.only(right: 12),
                                      child: _FamilyMemberCard(
                                        name: fm.name,
                                        relation: fm.relation,
                                        index: i,
                                        memberId: _member.id,
                                      ),
                                    );
                                  },
                                ),
                              ),
                              const SizedBox(height: 8),
                              // Page indicators
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: List.generate(family.length, (i) {
                                  return AnimatedContainer(
                                    duration:
                                        const Duration(milliseconds: 200),
                                    margin: const EdgeInsets.symmetric(
                                        horizontal: 3),
                                    width: _familyPage == i ? 18 : 6,
                                    height: 6,
                                    decoration: BoxDecoration(
                                      color: _familyPage == i
                                          ? AppColors.gold
                                          : Colors.white24,
                                      borderRadius: AppTheme.radiusPill,
                                    ),
                                  );
                                }),
                              ),
                              const SizedBox(height: 24),
                            ],

                            // ── Credential tiles ──────────────────────────
                            Row(
                              children: [
                                Expanded(
                                  child: _CredentialTile(
                                    label: 'Member ID',
                                    value: _member.id,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: _CredentialTile(
                                    label: 'Temp PIN',
                                    value: _member.pin,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),

                            // ── Settlement notice ─────────────────────────
                            Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                borderRadius: AppTheme.radiusMd,
                                border: Border.all(
                                  color: AppColors.orange.withOpacity(0.4),
                                  width: 1.5,
                                ),
                                color: AppColors.orange.withOpacity(0.08),
                              ),
                              child: Row(
                                children: [
                                  const Icon(Icons.receipt_long_rounded,
                                      color: AppColors.gold, size: 20),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'EGP 50,000 remaining',
                                          style:
                                              AppTypography.titleSm.copyWith(
                                            color: Colors.white,
                                          ),
                                        ),
                                        Text(
                                          'Across 5 installments · next due 20 Aug 2026',
                                          style:
                                              AppTypography.bodySm.copyWith(
                                            color: Colors.white60,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        bottomNavigationBar: LeadsActionBar(
          solid: false,
          children: [
            LeadsBtn(
              label: 'Go to Member Dashboard',
              variant: BtnVariant.gold,
              onTap: () => context.go('/member'),
            ),
            LeadsBtn(
              label: 'Download Card',
              variant: BtnVariant.light,
              icon: const Icon(Icons.download_rounded,
                  color: Colors.white, size: 18),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text('Card download coming soon'),
                    backgroundColor: AppColors.navy2,
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                        borderRadius: AppTheme.radiusMd),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _FamilyMemberCard extends StatelessWidget {
  final String name;
  final String relation;
  final int index;
  final String memberId;

  const _FamilyMemberCard({
    required this.name,
    required this.relation,
    required this.index,
    required this.memberId,
  });

  @override
  Widget build(BuildContext context) {
    final colors = [
      [const Color(0xFF1A3A6B), const Color(0xFF0A1E40)],
      [const Color(0xFF2A3B5E), const Color(0xFF111C33)],
      [const Color(0xFF1E3560), const Color(0xFF0D1B38)],
    ];
    final c = colors[index % colors.length];

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: c, begin: Alignment.topLeft, end: Alignment.bottomRight),
        borderRadius: AppTheme.radiusXl,
        border: Border.all(color: Colors.white.withOpacity(0.1), width: 1),
        boxShadow: [AppTheme.shadowMd],
      ),
      padding: const EdgeInsets.all(20),
      child: Stack(
        children: [
          Positioned(
            right: -10,
            bottom: -10,
            child: const AppCrest(size: 48, mono: true),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const AppCrest(size: 22),
                  const SizedBox(width: 8),
                  Text(
                    'LEADS SPORTS CLUB',
                    style: AppTypography.eyebrow.copyWith(
                      color: Colors.white54,
                      fontSize: 8,
                      letterSpacing: 1.2,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.gold.withOpacity(0.2),
                  borderRadius: AppTheme.radiusPill,
                ),
                child: Text(
                  relation,
                  style: AppTypography.caption.copyWith(
                    color: AppColors.gold,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                name,
                style: AppTypography.display3.copyWith(
                  color: Colors.white,
                  fontSize: 18,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                memberId,
                style: AppTypography.mono.copyWith(
                  color: Colors.white54,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CredentialTile extends StatefulWidget {
  final String label;
  final String value;

  const _CredentialTile({required this.label, required this.value});

  @override
  State<_CredentialTile> createState() => _CredentialTileState();
}

class _CredentialTileState extends State<_CredentialTile> {
  bool _copied = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        await Clipboard.setData(ClipboardData(text: widget.value));
        setState(() => _copied = true);
        Future.delayed(const Duration(seconds: 2), () {
          if (mounted) setState(() => _copied = false);
        });
      },
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.08),
          borderRadius: AppTheme.radiusMd,
          border: Border.all(
            color: _copied
                ? AppColors.ok.withOpacity(0.5)
                : Colors.white.withOpacity(0.12),
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.label,
              style: AppTypography.caption.copyWith(color: Colors.white38),
            ),
            const SizedBox(height: 6),
            Text(
              widget.value,
              style: AppTypography.mono.copyWith(
                color: Colors.white,
                fontSize: 14,
                letterSpacing: 2,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(
                  _copied ? Icons.check_rounded : Icons.copy_rounded,
                  color: _copied ? AppColors.ok : Colors.white38,
                  size: 13,
                ),
                const SizedBox(width: 4),
                Text(
                  _copied ? 'Copied!' : 'Tap to copy',
                  style: AppTypography.caption.copyWith(
                    color: _copied ? AppColors.ok : Colors.white38,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
