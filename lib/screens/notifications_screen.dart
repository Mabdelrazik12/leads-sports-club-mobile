import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../theme/colors.dart';
import '../theme/typography.dart';
import '../theme/theme.dart';
import '../widgets/app_widgets.dart';
import '../data/mock_data.dart';

class NotificationsScreen extends ConsumerStatefulWidget {
  const NotificationsScreen({super.key});

  @override
  ConsumerState<NotificationsScreen> createState() =>
      _NotificationsScreenState();
}

class _NotificationsScreenState extends ConsumerState<NotificationsScreen> {
  String _tabId = 'all';

  @override
  Widget build(BuildContext context) {
    final allNotifs = MockData.notifications;

    final filtered = allNotifs.where((n) {
      if (_tabId == 'all') return true;
      if (_tabId == 'payments') return n.cat == 'payments';
      if (_tabId == 'status') return n.cat == 'status';
      return true;
    }).toList();

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: LeadsAppBar(
        title: 'Notifications',
        onBack: () => context.pop(),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
            child: LeadsSegTabs(
              tabs: const [
                (id: 'all', label: 'All'),
                (id: 'payments', label: 'Payments'),
                (id: 'status', label: 'Status'),
              ],
              value: _tabId,
              onChange: (id) => setState(() => _tabId = id),
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: filtered.isEmpty
                ? Center(
                    child: Text(
                      'No notifications',
                      style: AppTypography.body.copyWith(color: AppColors.ink3),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 32),
                    itemCount: filtered.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      return _NotifCard(notif: filtered[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _NotifCard extends StatelessWidget {
  final dynamic notif;

  const _NotifCard({required this.notif});

  ({Color bg, Color fg, IconData icon}) _toneAssets(String tone) {
    switch (tone) {
      case 'ok':
        return (
          bg: AppColors.okBg,
          fg: AppColors.ok,
          icon: Icons.check_circle,
        );
      case 'warn':
        return (
          bg: AppColors.warnBg,
          fg: AppColors.warn,
          icon: Icons.account_balance_wallet,
        );
      case 'info':
        return (
          bg: AppColors.infoBg,
          fg: AppColors.info,
          icon: Icons.calendar_today,
        );
      case 'danger':
        return (
          bg: AppColors.dangerBg,
          fg: AppColors.danger,
          icon: Icons.warning_amber,
        );
      default:
        return (
          bg: AppColors.bg,
          fg: AppColors.ink3,
          icon: Icons.info_outline,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final assets = _toneAssets(notif.tone as String);
    final action = notif.action as String?;
    final go = notif.go as String?;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: AppTheme.radiusLg,
        boxShadow: const [AppTheme.shadowSm],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Tone icon box
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: assets.bg,
                  borderRadius: AppTheme.radiusSm,
                ),
                child: Icon(assets.icon, color: assets.fg, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      notif.title as String,
                      style: AppTypography.titleSm.copyWith(color: AppColors.ink),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      notif.time as String,
                      style: AppTypography.caption.copyWith(color: AppColors.ink3),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            notif.body as String,
            style: AppTypography.bodyMd.copyWith(color: AppColors.ink2),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          if (action != null && action.isNotEmpty) ...[
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerLeft,
              child: LeadsBtn(
                label: action,
                variant: BtnVariant.ghost,
                fullWidth: false,
                height: 38,
                onTap: () {
          final routeMap = {
            'installmentChoose': '/installment-choose',
            'installmentOnline': '/installment-online',
            'hub': '/hub',
            'activation': '/activation',
            'installment': '/installment',
            'interview': '/interview',
            'member': '/member',
          };
          final route = routeMap[go] ?? (go != null ? '/$go' : '/hub');
          context.go(route);
        },
              ),
            ),
          ],
        ],
      ),
    );
  }
}
