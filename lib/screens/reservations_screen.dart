import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../theme/colors.dart';
import '../theme/typography.dart';
import '../theme/theme.dart';
import '../widgets/app_widgets.dart';
import '../data/mock_data.dart';
import '../providers/app_provider.dart';
import '../models/models.dart';

class ReservationsScreen extends ConsumerStatefulWidget {
  const ReservationsScreen({super.key});

  @override
  ConsumerState<ReservationsScreen> createState() => _ReservationsScreenState();
}

class _ReservationsScreenState extends ConsumerState<ReservationsScreen> {
  int _selectedSportIndex = 0;
  int _selectedDateIndex = 0;
  String _selectedTab = 'slots';

  Sport get _sport => MockData.sports[_selectedSportIndex];

  DateTime get _selectedDate =>
      DateTime.now().add(Duration(days: _selectedDateIndex));

  String _tierForHour(int hour) {
    if (hour >= 6 && hour < 9) return 'offpeak';
    if (hour >= 17) return 'peak';
    return 'standard';
  }

  Color _chipBgColor(String tier) {
    switch (tier) {
      case 'offpeak':
        return AppColors.okBg;
      case 'peak':
        return AppColors.dangerBg;
      default:
        return AppColors.card;
    }
  }

  Color _chipTextColor(String tier) {
    switch (tier) {
      case 'offpeak':
        return AppColors.ok;
      case 'peak':
        return AppColors.danger;
      default:
        return AppColors.ink2;
    }
  }

  bool _isBooked(int hour, int courtIndex) => hour % 3 == 0 && courtIndex == 0;

  String _formatDate(DateTime d) {
    const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return '${days[d.weekday - 1]} ${d.day} ${months[d.month - 1]}';
  }

  String _shortDate(DateTime d) {
    const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return '${days[d.weekday - 1]}\n${d.day}';
  }

  void _openBookingSheet(int hour, int court) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _BookingSheet(
        sport: _sport,
        court: court,
        date: _selectedDate,
        hour: hour,
        onConfirm: (booking) {
          ref.read(appProvider.notifier).addBooking(booking);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bookings = ref.watch(bookingsProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: LeadsAppBar(
        title: 'Court Reservations',
        onBack: () => context.pop(),
        trailing: const Icon(Icons.sports_tennis_rounded,
            color: AppColors.navy, size: 22),
      ),
      body: Column(
        children: [
          Expanded(
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Tier legend chips
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: [
                              _TierChip(
                                label: 'Off-peak 06–09 · −30%',
                                fg: AppColors.ok,
                                bg: AppColors.okBg,
                              ),
                              const SizedBox(width: 8),
                              _TierChip(
                                label: 'Standard 09–17',
                                fg: AppColors.ink2,
                                bg: AppColors.bg2,
                              ),
                              const SizedBox(width: 8),
                              _TierChip(
                                label: 'Peak 17–22 · +50%',
                                fg: AppColors.danger,
                                bg: AppColors.dangerBg,
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Sport selector
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColors.card,
                            borderRadius: AppTheme.radiusSm,
                            border: Border.all(color: AppColors.line),
                            boxShadow: [AppTheme.shadowSm],
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<int>(
                              value: _selectedSportIndex,
                              isExpanded: true,
                              icon: const Icon(Icons.expand_more_rounded,
                                  color: AppColors.ink2),
                              style: AppTypography.body.copyWith(color: AppColors.ink),
                              onChanged: (v) {
                                if (v != null) setState(() => _selectedSportIndex = v);
                              },
                              items: List.generate(MockData.sports.length, (i) {
                                final s = MockData.sports[i];
                                return DropdownMenuItem(
                                  value: i,
                                  child: Row(
                                    children: [
                                      Text(s.emoji, style: const TextStyle(fontSize: 20)),
                                      const SizedBox(width: 10),
                                      Text(s.name,
                                          style: AppTypography.titleMd),
                                      const Spacer(),
                                      Text(
                                        'EGP ${s.pricePerHour.toInt()}/hr',
                                        style: AppTypography.bodySm
                                            .copyWith(color: AppColors.orange),
                                      ),
                                    ],
                                  ),
                                );
                              }),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      // 7-day date strip
                      SizedBox(
                        height: 68,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          itemCount: 7,
                          separatorBuilder: (_, __) => const SizedBox(width: 8),
                          itemBuilder: (_, i) {
                            final date =
                                DateTime.now().add(Duration(days: i));
                            final selected = i == _selectedDateIndex;
                            return GestureDetector(
                              onTap: () =>
                                  setState(() => _selectedDateIndex = i),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 150),
                                width: 52,
                                decoration: BoxDecoration(
                                  color: selected
                                      ? AppColors.orange
                                      : AppColors.bg2,
                                  borderRadius: AppTheme.radiusMd,
                                ),
                                child: Center(
                                  child: Text(
                                    _shortDate(date),
                                    textAlign: TextAlign.center,
                                    style: AppTypography.bodySm.copyWith(
                                      fontWeight: FontWeight.w700,
                                      color: selected
                                          ? Colors.white
                                          : AppColors.ink2,
                                      height: 1.5,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Segmented tabs
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: LeadsSegTabs(
                          tabs: const [
                            (id: 'slots', label: 'Slots'),
                            (id: 'cancellation', label: 'Cancellation'),
                            (id: 'bookings', label: 'My Bookings'),
                          ],
                          value: _selectedTab,
                          onChange: (v) => setState(() => _selectedTab = v),
                        ),
                      ),

                      const SizedBox(height: 12),
                    ],
                  ),
                ),

                // Tab content
                if (_selectedTab == 'slots')
                  SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (_, index) {
                        final hour = 6 + index;
                        final tier = _tierForHour(hour);
                        final timeLabel =
                            '${hour.toString().padLeft(2, '0')}:00';
                        return Padding(
                          padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                          child: Row(
                            children: [
                              SizedBox(
                                width: 48,
                                child: Text(
                                  timeLabel,
                                  style: AppTypography.bodySm.copyWith(
                                      color: AppColors.ink3,
                                      fontWeight: FontWeight.w600),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Row(
                                  children:
                                      List.generate(4, (courtIndex) {
                                    final booked =
                                        _isBooked(hour, courtIndex);
                                    return Expanded(
                                      child: Padding(
                                        padding: EdgeInsets.only(
                                            left: courtIndex > 0 ? 6 : 0),
                                        child: GestureDetector(
                                          onTap: booked
                                              ? null
                                              : () => _openBookingSheet(
                                                  hour, courtIndex + 1),
                                          child: Container(
                                            height: 38,
                                            decoration: BoxDecoration(
                                              color: booked
                                                  ? AppColors.bg2
                                                  : _chipBgColor(tier),
                                              borderRadius:
                                                  AppTheme.radiusSm,
                                              border: booked
                                                  ? null
                                                  : Border.all(
                                                      color: _chipTextColor(
                                                              tier)
                                                          .withOpacity(0.3),
                                                      width: 1),
                                            ),
                                            child: Center(
                                              child: booked
                                                  ? Text('Booked',
                                                      style: AppTypography
                                                          .caption
                                                          .copyWith(
                                                              color: AppColors
                                                                  .ink3))
                                                  : Text(
                                                      'C${courtIndex + 1}',
                                                      style: AppTypography
                                                          .bodySm
                                                          .copyWith(
                                                        color:
                                                            _chipTextColor(
                                                                tier),
                                                        fontWeight:
                                                            FontWeight.w700,
                                                      )),
                                            ),
                                          ),
                                        ),
                                      ),
                                    );
                                  }),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                      childCount: 16, // 06:00 to 21:00
                    ),
                  ),

                if (_selectedTab == 'cancellation')
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          _PolicyCard(
                            timeLabel: '>24 hours before',
                            policy: 'Full refund',
                            icon: Icons.check_circle_outline_rounded,
                            fg: AppColors.ok,
                            bg: AppColors.okBg,
                          ),
                          const SizedBox(height: 12),
                          _PolicyCard(
                            timeLabel: '6–24 hours before',
                            policy: '50% fee charged',
                            icon: Icons.schedule_rounded,
                            fg: AppColors.warn,
                            bg: AppColors.warnBg,
                          ),
                          const SizedBox(height: 12),
                          _PolicyCard(
                            timeLabel: '<6 hours before',
                            policy: 'No refund',
                            icon: Icons.cancel_outlined,
                            fg: AppColors.danger,
                            bg: AppColors.dangerBg,
                          ),
                        ],
                      ),
                    ),
                  ),

                if (_selectedTab == 'bookings')
                  bookings.isEmpty
                      ? SliverToBoxAdapter(
                          child: Padding(
                            padding: const EdgeInsets.all(40),
                            child: Column(
                              children: [
                                Icon(Icons.event_busy_rounded,
                                    size: 48, color: AppColors.ink3),
                                const SizedBox(height: 12),
                                Text('No bookings yet',
                                    style: AppTypography.titleMd
                                        .copyWith(color: AppColors.ink2)),
                                const SizedBox(height: 6),
                                Text('Reserve a court from the Slots tab',
                                    style: AppTypography.bodySm
                                        .copyWith(color: AppColors.ink3),
                                    textAlign: TextAlign.center),
                              ],
                            ),
                          ),
                        )
                      : SliverList(
                          delegate: SliverChildBuilderDelegate(
                            (_, i) {
                              final b = bookings[i];
                              return Padding(
                                padding: const EdgeInsets.fromLTRB(
                                    16, 0, 16, 12),
                                child: LeadsCard(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Text(b.sport,
                                              style: AppTypography.titleMd),
                                          const SizedBox(width: 8),
                                          AppBadge(
                                            label: 'Court ${b.court}',
                                            tone: BadgeTone.info,
                                            small: true,
                                          ),
                                          const Spacer(),
                                          GestureDetector(
                                            onTap: () => ref
                                                .read(appProvider.notifier)
                                                .cancelBooking(i),
                                            child: Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 12,
                                                      vertical: 6),
                                              decoration: BoxDecoration(
                                                color: AppColors.dangerBg,
                                                borderRadius:
                                                    AppTheme.radiusPill,
                                              ),
                                              child: Text('Cancel',
                                                  style: AppTypography.caption
                                                      .copyWith(
                                                          color:
                                                              AppColors.danger,
                                                          fontWeight:
                                                              FontWeight.w700)),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        _formatDate(b.date),
                                        style: AppTypography.bodyMd
                                            .copyWith(color: AppColors.ink2),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        '${b.hour.toString().padLeft(2, '0')}:00 · ${b.durationHours}h · ${b.guests} guest${b.guests != 1 ? 's' : ''}',
                                        style: AppTypography.bodySm
                                            .copyWith(color: AppColors.ink3),
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        formatMoney(b.totalPrice, 'EGP'),
                                        style: AppTypography.titleMd
                                            .copyWith(color: AppColors.orange),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                            childCount: bookings.length,
                          ),
                        ),

                const SliverToBoxAdapter(child: SizedBox(height: 32)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Tier chip ────────────────────────────────────────────────────────────────

class _TierChip extends StatelessWidget {
  final String label;
  final Color fg;
  final Color bg;

  const _TierChip(
      {required this.label, required this.fg, required this.bg});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: AppTheme.radiusPill,
      ),
      child: Text(label,
          style:
              AppTypography.bodySm.copyWith(color: fg, fontWeight: FontWeight.w700)),
    );
  }
}

// ─── Policy card ─────────────────────────────────────────────────────────────

class _PolicyCard extends StatelessWidget {
  final String timeLabel;
  final String policy;
  final IconData icon;
  final Color fg;
  final Color bg;

  const _PolicyCard({
    required this.timeLabel,
    required this.policy,
    required this.icon,
    required this.fg,
    required this.bg,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: AppTheme.radiusLg,
        border: Border.all(color: fg.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: fg.withOpacity(0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: fg, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(timeLabel,
                    style: AppTypography.bodySm.copyWith(color: fg.withOpacity(0.8))),
                Text(policy,
                    style: AppTypography.titleMd.copyWith(color: fg)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Booking Sheet ────────────────────────────────────────────────────────────

class _BookingSheet extends ConsumerStatefulWidget {
  final Sport sport;
  final int court;
  final DateTime date;
  final int hour;
  final void Function(Booking) onConfirm;

  const _BookingSheet({
    required this.sport,
    required this.court,
    required this.date,
    required this.hour,
    required this.onConfirm,
  });

  @override
  ConsumerState<_BookingSheet> createState() => _BookingSheetState();
}

class _BookingSheetState extends ConsumerState<_BookingSheet> {
  int _duration = 1;
  int _guests = 0;
  bool _repeatWeekly = false;

  String _tierForHour(int hour) {
    if (hour >= 6 && hour < 9) return 'offpeak';
    if (hour >= 17) return 'peak';
    return 'standard';
  }

  double get _baseRate {
    final tier = _tierForHour(widget.hour);
    switch (tier) {
      case 'offpeak':
        return widget.sport.pricePerHour * 0.7;
      case 'peak':
        return widget.sport.pricePerHour * 1.5;
      default:
        return widget.sport.pricePerHour;
    }
  }

  double get _courtCost => _baseRate * _duration;
  double get _guestCost => _guests * MockData.guestFeePerPerson;
  double get _totalCost => _courtCost + _guestCost;

  String get _tierLabel {
    switch (_tierForHour(widget.hour)) {
      case 'offpeak':
        return 'Off-Peak';
      case 'peak':
        return 'Peak';
      default:
        return 'Standard';
    }
  }

  BadgeTone get _tierBadgeTone {
    switch (_tierForHour(widget.hour)) {
      case 'offpeak':
        return BadgeTone.ok;
      case 'peak':
        return BadgeTone.danger;
      default:
        return BadgeTone.neutral;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      padding: EdgeInsets.fromLTRB(
          20, 20, 20, 20 + MediaQuery.of(context).padding.bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Handle
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.line,
                borderRadius: AppTheme.radiusPill,
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Header
          Row(
            children: [
              Text(widget.sport.emoji, style: const TextStyle(fontSize: 28)),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                        '${widget.sport.name} · Court ${widget.court}',
                        style: AppTypography.titleMd),
                    const SizedBox(height: 4),
                    AppBadge(label: _tierLabel, tone: _tierBadgeTone, small: true),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Date + time
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: AppColors.bg,
              borderRadius: AppTheme.radiusSm,
            ),
            child: Row(
              children: [
                const Icon(Icons.calendar_today_outlined,
                    size: 16, color: AppColors.ink3),
                const SizedBox(width: 8),
                Text(
                  '${_weekdayLabel(widget.date.weekday)}, ${widget.date.day} ${_monthLabel(widget.date.month)}',
                  style: AppTypography.bodySm.copyWith(color: AppColors.ink2),
                ),
                const SizedBox(width: 16),
                const Icon(Icons.access_time_rounded,
                    size: 16, color: AppColors.ink3),
                const SizedBox(width: 8),
                Text(
                  '${widget.hour.toString().padLeft(2, '0')}:00',
                  style: AppTypography.bodySm.copyWith(color: AppColors.ink2),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Duration stepper
          _StepperRow(
            label: 'Duration',
            value: _duration,
            unit: _duration == 1 ? 'hour' : 'hours',
            min: 1,
            max: 4,
            onDecrement: () => setState(() => _duration--),
            onIncrement: () => setState(() => _duration++),
          ),

          const SizedBox(height: 14),

          // Guests stepper
          _StepperRow(
            label: 'Guests',
            value: _guests,
            unit: _guests == 1 ? 'guest' : 'guests',
            min: 0,
            max: 6,
            hint: 'EGP 75/person',
            onDecrement: () => setState(() => _guests--),
            onIncrement: () => setState(() => _guests++),
          ),

          const SizedBox(height: 14),

          // Repeat weekly toggle
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Repeat weekly',
                        style: AppTypography.bodyMd
                            .copyWith(fontWeight: FontWeight.w600)),
                    Text('Book same slot every week',
                        style:
                            AppTypography.caption.copyWith(color: AppColors.ink3)),
                  ],
                ),
              ),
              LeadsToggle(
                value: _repeatWeekly,
                onChanged: (v) => setState(() => _repeatWeekly = v),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // Cost summary
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.bg,
              borderRadius: AppTheme.radiusMd,
            ),
            child: Column(
              children: [
                _CostRow(
                  label: 'Court (${_duration}h)',
                  value: formatMoney(_courtCost, 'EGP'),
                ),
                if (_guests > 0) ...[
                  const SizedBox(height: 6),
                  _CostRow(
                    label: 'Guests (${_guests}× EGP ${MockData.guestFeePerPerson.toInt()})',
                    value: formatMoney(_guestCost, 'EGP'),
                  ),
                ],
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 8),
                  child: Divider(color: AppColors.line, height: 1),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Total',
                        style: AppTypography.titleMd),
                    Text(formatMoney(_totalCost, 'EGP'),
                        style: AppTypography.titleMd
                            .copyWith(color: AppColors.orange)),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Buttons
          Row(
            children: [
              Expanded(
                child: LeadsBtn(
                  label: 'Cancel',
                  variant: BtnVariant.outline,
                  onTap: () => Navigator.of(context).pop(),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: LeadsBtn(
                  label: 'Pay with Card',
                  variant: BtnVariant.dark,
                  onTap: () {
                    widget.onConfirm(Booking(
                      sport: widget.sport.name,
                      court: widget.court,
                      date: widget.date,
                      hour: widget.hour,
                      durationHours: _duration,
                      guests: _guests,
                      repeatWeekly: _repeatWeekly,
                      totalPrice: _totalCost,
                    ));
                    Navigator.of(context).pop();
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _weekdayLabel(int wd) {
    const d = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return d[wd - 1];
  }

  String _monthLabel(int m) {
    const mo = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return mo[m - 1];
  }
}

class _StepperRow extends StatelessWidget {
  final String label;
  final int value;
  final String unit;
  final int min;
  final int max;
  final String? hint;
  final VoidCallback onDecrement;
  final VoidCallback onIncrement;

  const _StepperRow({
    required this.label,
    required this.value,
    required this.unit,
    required this.min,
    required this.max,
    required this.onDecrement,
    required this.onIncrement,
    this.hint,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label,
                  style: AppTypography.bodyMd
                      .copyWith(fontWeight: FontWeight.w600)),
              if (hint != null)
                Text(hint!,
                    style:
                        AppTypography.caption.copyWith(color: AppColors.ink3)),
            ],
          ),
        ),
        Row(
          children: [
            _StepBtn(
              icon: Icons.remove,
              onTap: value > min ? onDecrement : null,
            ),
            SizedBox(
              width: 52,
              child: Text(
                '$value $unit',
                textAlign: TextAlign.center,
                style: AppTypography.bodyMd
                    .copyWith(fontWeight: FontWeight.w700),
              ),
            ),
            _StepBtn(
              icon: Icons.add,
              onTap: value < max ? onIncrement : null,
            ),
          ],
        ),
      ],
    );
  }
}

class _StepBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;

  const _StepBtn({required this.icon, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          color: onTap != null ? AppColors.navy : AppColors.bg2,
          shape: BoxShape.circle,
        ),
        child: Icon(icon,
            size: 16,
            color: onTap != null ? Colors.white : AppColors.ink3),
      ),
    );
  }
}

class _CostRow extends StatelessWidget {
  final String label;
  final String value;

  const _CostRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: AppTypography.bodySm.copyWith(color: AppColors.ink2)),
        Text(value, style: AppTypography.bodySm.copyWith(color: AppColors.ink)),
      ],
    );
  }
}
