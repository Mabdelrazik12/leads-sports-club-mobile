import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../theme/colors.dart';
import '../theme/typography.dart';
import '../theme/theme.dart';
import '../widgets/app_widgets.dart';
import '../data/mock_data.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  bool biometricEnabled = false;
  bool notifEnabled = true;

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final member = MockData.member;

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: LeadsAppBar(
        title: 'Profile & Settings',
        onBack: () => context.pop(),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile header card
            LeadsCard(
              raised: true,
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  Container(
                    width: 72,
                    height: 72,
                    decoration: const BoxDecoration(
                      color: AppColors.navy,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        'KH',
                        style: AppTypography.display3.copyWith(
                          color: Colors.white,
                          fontSize: 26,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    member.name,
                    style: AppTypography.titleLg.copyWith(
                      fontSize: 20,
                      color: AppColors.ink,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'karim.hassan@example.com',
                    style: AppTypography.caption.copyWith(color: AppColors.ink3),
                  ),
                  const SizedBox(height: 8),
                  LeadsBtn(
                    label: 'Edit Profile',
                    variant: BtnVariant.ghost,
                    fullWidth: false,
                    height: 40,
                    onTap: () =>
                        _showSnackBar('Edit profile coming soon'),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Warning banner
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.warnBg,
                borderRadius: AppTheme.radiusMd,
              ),
              child: Row(
                children: [
                  const Icon(Icons.info_outline,
                      color: AppColors.warn, size: 20),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Text(
                      'Some details may need verification',
                      style: TextStyle(
                        color: AppColors.warn,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () => _showSnackBar('Review coming soon'),
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.warn,
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: const Text(
                      'Review',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Group 1: Personal Details
            _SectionHeader('PERSONAL DETAILS'),
            const SizedBox(height: 8),
            _SettingsGroup(
              children: [
                _SettingRow(
                  title: 'Full Name',
                  trailing: Text(
                    member.name,
                    style: AppTypography.bodyMd.copyWith(color: AppColors.ink2),
                  ),
                ),
                _SettingRow(
                  title: 'Email',
                  trailing: Text(
                    'karim.hassan@example.com',
                    style: AppTypography.bodyMd.copyWith(color: AppColors.ink2),
                  ),
                ),
                _SettingRow(
                  title: 'Mobile',
                  trailing: Text(
                    '+20 100 000 0000',
                    style: AppTypography.bodyMd.copyWith(color: AppColors.ink2),
                  ),
                ),
                _SettingRow(
                  title: 'Date of Birth',
                  trailing: Text(
                    '15 Mar 1990',
                    style: AppTypography.bodyMd.copyWith(color: AppColors.ink2),
                  ),
                  isLast: true,
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Group 2: Security & Access
            _SectionHeader('SECURITY & ACCESS'),
            const SizedBox(height: 8),
            _SettingsGroup(
              children: [
                _SettingRow(
                  title: 'Biometric Login',
                  trailing: LeadsToggle(
                    value: biometricEnabled,
                    onChanged: (v) => setState(() => biometricEnabled = v),
                  ),
                ),
                _SettingRow(
                  title: 'Change Password',
                  trailing: const Icon(Icons.chevron_right,
                      color: AppColors.ink3, size: 20),
                  onTap: () => _showSnackBar('Change password coming soon'),
                  isLast: true,
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Group 3: Preferences
            _SectionHeader('PREFERENCES'),
            const SizedBox(height: 8),
            _SettingsGroup(
              children: [
                _SettingRow(
                  title: 'Push Notifications',
                  trailing: LeadsToggle(
                    value: notifEnabled,
                    onChanged: (v) => setState(() => notifEnabled = v),
                  ),
                ),
                _SettingRow(
                  title: 'Language',
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'English',
                        style:
                            AppTypography.bodyMd.copyWith(color: AppColors.ink2),
                      ),
                      const Icon(Icons.chevron_right,
                          color: AppColors.ink3, size: 20),
                    ],
                  ),
                  isLast: true,
                ),
              ],
            ),

            const SizedBox(height: 32),

            // Sign out button
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => context.go('/welcome'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.danger,
                  side: const BorderSide(color: AppColors.danger, width: 1.5),
                  minimumSize: const Size(double.infinity, 54),
                  shape: const RoundedRectangleBorder(
                    borderRadius: AppTheme.radiusMd,
                  ),
                  textStyle: AppTypography.uiFont.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                child: const Text('Sign Out'),
              ),
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String text;
  const _SectionHeader(this.text);

  @override
  Widget build(BuildContext context) {
    return Eyebrow(text);
  }
}

class _SettingsGroup extends StatelessWidget {
  final List<Widget> children;
  const _SettingsGroup({required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: AppTheme.radiusLg,
        boxShadow: const [AppTheme.shadowSm],
      ),
      child: Column(
        children: children,
      ),
    );
  }
}

class _SettingRow extends StatelessWidget {
  final String title;
  final Widget trailing;
  final VoidCallback? onTap;
  final bool isLast;

  const _SettingRow({
    required this.title,
    required this.trailing,
    this.onTap,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          title: Text(
            title,
            style: AppTypography.bodyMd.copyWith(
              fontWeight: FontWeight.w600,
              color: AppColors.ink,
            ),
          ),
          trailing: trailing,
          onTap: onTap,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
        ),
        if (!isLast)
          const Divider(
            height: 1,
            thickness: 0.5,
            indent: 16,
            endIndent: 16,
            color: AppColors.line,
          ),
      ],
    );
  }
}
