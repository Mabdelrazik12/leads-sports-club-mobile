import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import '../theme/colors.dart';
import '../theme/typography.dart';
import '../theme/theme.dart';
import '../widgets/app_widgets.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  bool _termsAccepted = false;
  bool _showPassword = false;
  int _passwordStrength = 0;

  final TextEditingController _nameCtrl = TextEditingController();
  final TextEditingController _emailCtrl = TextEditingController();
  final TextEditingController _mobileCtrl = TextEditingController();
  final TextEditingController _passwordCtrl = TextEditingController();

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _mobileCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  void _onPasswordChanged(String value) {
    int strength;
    if (value.isEmpty) {
      strength = 0;
    } else if (value.length < 6) {
      strength = 1;
    } else if (value.length < 10) {
      strength = 2;
    } else if (value.length < 14) {
      strength = 3;
    } else {
      strength = 4;
    }
    setState(() => _passwordStrength = strength);
  }

  Color _strengthSegmentColor(int segment) {
    if (_passwordStrength == 0 || segment > _passwordStrength) {
      return AppColors.line;
    }
    if (_passwordStrength == 1) return AppColors.orange;
    if (_passwordStrength <= 3) return AppColors.gold;
    return AppColors.ok;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: LeadsAppBar(
        title: 'Create Account',
        onBack: () => context.pop(),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Auth hero section
                  _buildAuthHero(),
                  const SizedBox(height: 28),
                  // Full Name
                  LeadsField(
                    label: 'Full Name',
                    placeholder: 'John Doe',
                    controller: _nameCtrl,
                    keyboardType: TextInputType.name,
                  ),
                  const SizedBox(height: 16),
                  // Email
                  LeadsField(
                    label: 'Email',
                    placeholder: 'you@example.com',
                    controller: _emailCtrl,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 16),
                  // Mobile
                  LeadsField(
                    label: 'Mobile',
                    placeholder: '+971 50 000 0000',
                    controller: _mobileCtrl,
                    keyboardType: TextInputType.phone,
                  ),
                  const SizedBox(height: 16),
                  // Password — LeadsField handles show/hide internally
                  LeadsField(
                    label: 'Password',
                    placeholder: 'Create a strong password',
                    controller: _passwordCtrl,
                    obscureText: true,
                    onChanged: _onPasswordChanged,
                  ),
                  const SizedBox(height: 10),
                  // Password strength meter
                  _buildStrengthMeter(),
                  const SizedBox(height: 6),
                  _buildStrengthLabel(),
                  const SizedBox(height: 20),
                  // Terms checkbox
                  _buildTermsRow(),
                  const SizedBox(height: 8),
                ],
              ),
            ),
          ),
          // Sticky action bar
          LeadsActionBar(
            children: [
              // Primary CTA
              LeadsBtn(
                label: 'Create Account',
                variant: BtnVariant.primary,
                disabled: !_termsAccepted,
                onTap: _termsAccepted ? () => context.go('/hub') : null,
              ),
              // Divider with "or"
              Row(
                children: [
                  Expanded(
                    child: Divider(
                      color: AppColors.line,
                      height: 1,
                      thickness: 0.5,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Text(
                      'or',
                      style: AppTypography.caption.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppColors.ink3,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Divider(
                      color: AppColors.line,
                      height: 1,
                      thickness: 0.5,
                    ),
                  ),
                ],
              ),
              // Social buttons row
              Row(
                children: [
                  Expanded(
                    child: _SocialBtn(
                      label: 'Google',
                      icon: _GoogleIcon(),
                      onTap: () {},
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _SocialBtn(
                      label: 'Apple',
                      icon: Icon(
                        Icons.apple_rounded,
                        color: AppColors.ink,
                        size: 20,
                      ),
                      onTap: () {},
                    ),
                  ),
                ],
              ),
              // Sign in ghost link
              Center(
                child: TextButton(
                  onPressed: () => context.go('/login'),
                  child: Text(
                    'Already a Member? Sign in',
                    style: AppTypography.bodyMd.copyWith(
                      color: AppColors.ink3,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ─── Auth Hero ──────────────────────────────────────────────────────────────

  Widget _buildAuthHero() {
    return Column(
      children: [
        const AppCrest(size: 48),
        const SizedBox(height: 14),
        Text(
          'Create your\nguest account',
          textAlign: TextAlign.center,
          style: AppTypography.titleLg.copyWith(
            color: AppColors.ink,
            fontSize: 20,
            height: 1.3,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'Fill in your details below to get started',
          textAlign: TextAlign.center,
          style: AppTypography.bodySm.copyWith(
            color: AppColors.ink3,
          ),
        ),
      ],
    );
  }

  // ─── Strength Meter ─────────────────────────────────────────────────────────

  Widget _buildStrengthMeter() {
    return Row(
      children: List.generate(4, (i) {
        return Expanded(
          child: Container(
            height: 4,
            margin: EdgeInsets.only(right: i < 3 ? 4 : 0),
            decoration: BoxDecoration(
              color: _strengthSegmentColor(i + 1),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildStrengthLabel() {
    if (_passwordStrength == 0) return const SizedBox.shrink();

    final labels = ['', 'Weak', 'Fair', 'Good', 'Strong'];
    final colors = [
      Colors.transparent,
      AppColors.orange,
      AppColors.gold,
      AppColors.gold,
      AppColors.ok,
    ];

    return Align(
      alignment: Alignment.centerRight,
      child: Text(
        labels[_passwordStrength],
        style: AppTypography.caption.copyWith(
          color: colors[_passwordStrength],
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  // ─── Terms Row ──────────────────────────────────────────────────────────────

  Widget _buildTermsRow() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 24,
          height: 24,
          child: Checkbox(
            value: _termsAccepted,
            onChanged: (v) => setState(() => _termsAccepted = v ?? false),
            activeColor: AppColors.orange,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(5),
            ),
            side: BorderSide(color: AppColors.line, width: 1.5),
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            visualDensity: VisualDensity.compact,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: RichText(
            text: TextSpan(
              style: AppTypography.bodySm.copyWith(
                color: AppColors.ink2,
                height: 1.5,
              ),
              children: [
                const TextSpan(text: 'I agree to the '),
                WidgetSpan(
                  alignment: PlaceholderAlignment.baseline,
                  baseline: TextBaseline.alphabetic,
                  child: GestureDetector(
                    onTap: () {},
                    child: Text(
                      'Terms & Conditions',
                      style: AppTypography.bodySm.copyWith(
                        color: AppColors.gold,
                        fontWeight: FontWeight.w700,
                        height: 1.5,
                      ),
                    ),
                  ),
                ),
                const TextSpan(text: ' and '),
                WidgetSpan(
                  alignment: PlaceholderAlignment.baseline,
                  baseline: TextBaseline.alphabetic,
                  child: GestureDetector(
                    onTap: () {},
                    child: Text(
                      'Privacy Policy',
                      style: AppTypography.bodySm.copyWith(
                        color: AppColors.gold,
                        fontWeight: FontWeight.w700,
                        height: 1.5,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// ─── Social Button ────────────────────────────────────────────────────────────

class _SocialBtn extends StatelessWidget {
  final String label;
  final Widget icon;
  final VoidCallback? onTap;

  const _SocialBtn({
    required this.label,
    required this.icon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: AppTheme.radiusMd,
          border: Border.all(color: AppColors.line, width: 1.5),
          boxShadow: const [AppTheme.shadowSm],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            icon,
            const SizedBox(width: 8),
            Text(
              label,
              style: AppTypography.bodyMd.copyWith(
                color: AppColors.ink,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Google "G" Icon ─────────────────────────────────────────────────────────

class _GoogleIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 20,
      height: 20,
      child: CustomPaint(painter: _GoogleIconPainter()),
    );
  }
}

class _GoogleIconPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final double cx = size.width / 2;
    final double cy = size.height / 2;
    final double r = size.width / 2;

    // Draw the coloured arcs (simplified "G" representation)
    final Paint paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.175
      ..strokeCap = StrokeCap.round;

    // Red arc (top)
    paint.color = const Color(0xFFEA4335);
    canvas.drawArc(
      Rect.fromCircle(center: Offset(cx, cy), radius: r * 0.75),
      -2.37, 1.26, false, paint,
    );

    // Blue arc (left-bottom)
    paint.color = const Color(0xFF4285F4);
    canvas.drawArc(
      Rect.fromCircle(center: Offset(cx, cy), radius: r * 0.75),
      2.51, 1.97, false, paint,
    );

    // Yellow arc (bottom)
    paint.color = const Color(0xFFFBBC05);
    canvas.drawArc(
      Rect.fromCircle(center: Offset(cx, cy), radius: r * 0.75),
      1.26, 1.26, false, paint,
    );

    // Green arc (right-bottom)
    paint.color = const Color(0xFF34A853);
    canvas.drawArc(
      Rect.fromCircle(center: Offset(cx, cy), radius: r * 0.75),
      -0.79, 0.79, false, paint,
    );

    // Horizontal bar for "G"
    paint
      ..color = const Color(0xFF4285F4)
      ..strokeWidth = size.width * 0.175;
    canvas.drawLine(
      Offset(cx, cy),
      Offset(cx + r * 0.72, cy),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
