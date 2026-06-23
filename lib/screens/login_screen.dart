import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import '../theme/colors.dart';
import '../theme/typography.dart';
import '../theme/theme.dart';
import '../widgets/app_widgets.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  String _tab = 'member';
  bool _guestExpanded = false;

  final TextEditingController _emailCtrl = TextEditingController();
  final TextEditingController _passwordCtrl = TextEditingController();
  final TextEditingController _guestEmailCtrl = TextEditingController();
  final TextEditingController _guestPasswordCtrl = TextEditingController();

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    _guestEmailCtrl.dispose();
    _guestPasswordCtrl.dispose();
    super.dispose();
  }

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
            // Main content
            SafeArea(
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          // Segmented tabs
                          LeadsSegTabs(
                            tabs: const [
                              (id: 'member', label: 'Member'),
                              (id: 'guest', label: 'Guest'),
                            ],
                            value: _tab,
                            onChange: (v) => setState(() {
                              _tab = v;
                              _guestExpanded = false;
                            }),
                          ),
                          const SizedBox(height: 32),
                          // Tab content
                          if (_tab == 'member') _buildMemberTab(),
                          if (_tab == 'guest') _buildGuestTab(),
                          const SizedBox(height: 32),
                          // Explore link at bottom
                          TextButton(
                            onPressed: () => context.go('/club360'),
                            child: Text(
                              'Explore Club 360',
                              style: AppTypography.bodyMd.copyWith(
                                color: Colors.white.withOpacity(0.45),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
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

  // ─── Member Tab ─────────────────────────────────────────────────────────────

  Widget _buildMemberTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // App crest
        const AppCrest(size: 56),
        const SizedBox(height: 16),
        // Eyebrow
        const Eyebrow(
          'Step 01 — Choose Your Path',
          color: AppColors.gold,
        ),
        const SizedBox(height: 8),
        // Subtitle
        Text(
          'Select your access type',
          style: AppTypography.bodyMd.copyWith(
            color: Colors.white.withOpacity(0.7),
          ),
        ),
        const SizedBox(height: 28),
        // Email field
        LeadsField(
          label: 'Email',
          placeholder: 'you@example.com',
          controller: _emailCtrl,
          keyboardType: TextInputType.emailAddress,
        ),
        const SizedBox(height: 14),
        // Password field — LeadsField handles show/hide internally when obscureText=true
        LeadsField(
          label: 'Password',
          placeholder: 'Your password',
          controller: _passwordCtrl,
          obscureText: true,
        ),
        const SizedBox(height: 8),
        // Forgot password
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: () {},
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero,
              minimumSize: const Size(0, 36),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Text(
              'Forgot password?',
              style: AppTypography.bodySm.copyWith(
                color: AppColors.gold,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),
        // Sign In button
        LeadsBtn(
          label: 'Sign In',
          variant: BtnVariant.gold,
          onTap: () => context.go('/hub'),
        ),
        const SizedBox(height: 20),
        // Divider with "or"
        Row(
          children: [
            Expanded(
              child: Divider(
                color: Colors.white.withOpacity(0.12),
                height: 1,
                thickness: 0.5,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: Text(
                'or',
                style: AppTypography.caption.copyWith(
                  color: Colors.white.withOpacity(0.4),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Expanded(
              child: Divider(
                color: Colors.white.withOpacity(0.12),
                height: 1,
                thickness: 0.5,
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        // Fingerprint login button
        GestureDetector(
          onTap: () {},
          child: Container(
            height: 54,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.transparent,
              borderRadius: AppTheme.radiusMd,
              border: Border.all(
                color: Colors.white.withOpacity(0.22),
                width: 1.5,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.fingerprint_rounded,
                  color: Colors.white.withOpacity(0.8),
                  size: 22,
                ),
                const SizedBox(width: 10),
                Text(
                  'Login with Fingerprint',
                  style: AppTypography.uiFont.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Colors.white.withOpacity(0.8),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ─── Guest Tab ──────────────────────────────────────────────────────────────

  Widget _buildGuestTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Card 1 — New user / create guest account
        GestureDetector(
          onTap: () => context.go('/register'),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.06),
              borderRadius: AppTheme.radiusLg,
              border: Border.all(
                color: AppColors.orange.withOpacity(0.55),
                width: 1.5,
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Eyebrow('New User', color: AppColors.gold),
                      const SizedBox(height: 6),
                      Text(
                        'Create Guest Account',
                        style: AppTypography.titleMd.copyWith(
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        'Start your membership journey',
                        style: AppTypography.bodySm.copyWith(
                          color: Colors.white.withOpacity(0.5),
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  color: AppColors.gold,
                  size: 18,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        // Card 2 — Returning guest / login
        GestureDetector(
          onTap: () => setState(() => _guestExpanded = !_guestExpanded),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.06),
              borderRadius: AppTheme.radiusLg,
              border: Border.all(
                color: _guestExpanded
                    ? AppColors.orange.withOpacity(0.8)
                    : AppColors.orange.withOpacity(0.55),
                width: 1.5,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Eyebrow('Returning Guest', color: AppColors.gold),
                          const SizedBox(height: 6),
                          Text(
                            'Login as Guest',
                            style: AppTypography.titleMd.copyWith(
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                    AnimatedRotation(
                      turns: _guestExpanded ? 0.25 : 0,
                      duration: const Duration(milliseconds: 200),
                      child: Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: AppColors.gold,
                        size: 18,
                      ),
                    ),
                  ],
                ),
                // Expanded fields
                AnimatedCrossFade(
                  firstChild: const SizedBox.shrink(),
                  secondChild: Column(
                    children: [
                      const SizedBox(height: 16),
                      LeadsField(
                        label: 'Email',
                        placeholder: 'you@example.com',
                        controller: _guestEmailCtrl,
                        keyboardType: TextInputType.emailAddress,
                      ),
                      const SizedBox(height: 12),
                      LeadsField(
                        label: 'Password',
                        placeholder: 'Your password',
                        controller: _guestPasswordCtrl,
                        obscureText: true,
                      ),
                      const SizedBox(height: 16),
                      LeadsBtn(
                        label: 'Sign In',
                        variant: BtnVariant.gold,
                        onTap: () => context.go('/hub'),
                      ),
                    ],
                  ),
                  crossFadeState: _guestExpanded
                      ? CrossFadeState.showSecond
                      : CrossFadeState.showFirst,
                  duration: const Duration(milliseconds: 250),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
