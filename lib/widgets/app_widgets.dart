import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../theme/colors.dart';
import '../theme/typography.dart';
import '../theme/theme.dart';
import '../providers/app_provider.dart';

// ─── App Bar ────────────────────────────────────────────────────────────────

class LeadsAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final VoidCallback? onBack;
  final Widget? trailing;
  final bool light;
  final bool big;

  const LeadsAppBar({
    super.key,
    this.title,
    this.onBack,
    this.trailing,
    this.light = false,
    this.big = false,
  });

  @override
  Size get preferredSize => Size.fromHeight(big ? 100 : 56);

  @override
  Widget build(BuildContext context) {
    final txtColor = light ? Colors.white : AppColors.ink;
    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: light
          ? Colors.transparent
          : AppColors.bg.withOpacity(0.88),
      flexibleSpace: light
          ? null
          : ClipRect(
              child: BackdropFilter(
                filter: ColorFilter.mode(Colors.transparent, BlendMode.color),
                child: Container(color: Colors.transparent),
              ),
            ),
      elevation: 0,
      scrolledUnderElevation: 0,
      systemOverlayStyle: light
          ? SystemUiOverlayStyle.light
          : SystemUiOverlayStyle.dark,
      leading: onBack != null
          ? IconButton(
              icon: Icon(Icons.arrow_back_ios_new_rounded,
                  color: txtColor, size: 20),
              onPressed: onBack,
            )
          : null,
      title: title != null
          ? Text(title!,
              style: AppTypography.titleLg.copyWith(color: txtColor))
          : null,
      centerTitle: true,
      actions: trailing != null ? [trailing!, const SizedBox(width: 8)] : null,
    );
  }
}

// ─── Primary Button ──────────────────────────────────────────────────────────

enum BtnVariant { primary, gold, dark, outline, light, ghost, soft }

class LeadsBtn extends ConsumerWidget {
  final String label;
  final VoidCallback? onTap;
  final BtnVariant variant;
  final bool fullWidth;
  final bool disabled;
  final Widget? icon;
  final Widget? iconRight;
  final double? height;

  const LeadsBtn({
    super.key,
    required this.label,
    this.onTap,
    this.variant = BtnVariant.primary,
    this.fullWidth = true,
    this.disabled = false,
    this.icon,
    this.iconRight,
    this.height,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final btnHeight = height ?? 54.0;

    Color bg;
    Color fg;
    BoxDecoration? decoration;
    BoxShadow? shadow;

    switch (variant) {
      case BtnVariant.primary:
        bg = AppColors.orange;
        fg = Colors.white;
        shadow = const BoxShadow(
          color: Color(0x55E8772E),
          blurRadius: 20,
          offset: Offset(0, 8),
          spreadRadius: -8,
        );
      case BtnVariant.gold:
        bg = AppColors.gold;
        fg = Colors.white;
        decoration = BoxDecoration(
          gradient: const LinearGradient(
            colors: [AppColors.gold, AppColors.goldDeep],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: AppTheme.radiusMd,
          boxShadow: [
            BoxShadow(
              color: AppColors.goldDeep.withOpacity(0.35),
              blurRadius: 20,
              offset: const Offset(0, 8),
              spreadRadius: -8,
            ),
          ],
        );
        bg = Colors.transparent;
        fg = Colors.white;
      case BtnVariant.dark:
        bg = AppColors.ink;
        fg = Colors.white;
      case BtnVariant.outline:
        bg = Colors.transparent;
        fg = AppColors.ink;
        decoration = BoxDecoration(
          borderRadius: AppTheme.radiusMd,
          border: Border.all(color: AppColors.line, width: 1.5),
        );
      case BtnVariant.light:
        bg = Colors.white.withOpacity(0.14);
        fg = Colors.white;
        decoration = BoxDecoration(
          borderRadius: AppTheme.radiusMd,
          color: bg,
          border: Border.all(color: Colors.white.withOpacity(0.28)),
        );
        bg = Colors.transparent;
      case BtnVariant.ghost:
        bg = Colors.transparent;
        fg = AppColors.orange;
      case BtnVariant.soft:
        bg = AppColors.card;
        fg = AppColors.ink;
        shadow = AppTheme.shadowSm;
    }

    final child = Row(
      mainAxisSize: fullWidth ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (icon != null) ...[icon!, const SizedBox(width: 9)],
        Text(label,
            style: AppTypography.uiFont.copyWith(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: fg,
              letterSpacing: 0.1,
            )),
        if (iconRight != null) ...[const SizedBox(width: 9), iconRight!],
      ],
    );

    return Opacity(
      opacity: disabled ? 0.45 : 1.0,
      child: GestureDetector(
        onTap: disabled ? null : onTap,
        child: Container(
          height: btnHeight,
          width: fullWidth ? double.infinity : null,
          padding: const EdgeInsets.symmetric(horizontal: 22),
          decoration: decoration ??
              BoxDecoration(
                color: bg,
                borderRadius: AppTheme.radiusMd,
                boxShadow: shadow != null ? [shadow] : null,
              ),
          child: Center(child: child),
        ),
      ),
    );
  }
}

// ─── Input Field ─────────────────────────────────────────────────────────────

class LeadsField extends StatefulWidget {
  final String? label;
  final String? placeholder;
  final TextEditingController? controller;
  final TextInputType keyboardType;
  final bool obscureText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final String? hint;
  final bool optional;
  final void Function(String)? onChanged;
  final int maxLines;

  const LeadsField({
    super.key,
    this.label,
    this.placeholder,
    this.controller,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.prefixIcon,
    this.suffixIcon,
    this.hint,
    this.optional = false,
    this.onChanged,
    this.maxLines = 1,
  });

  @override
  State<LeadsField> createState() => _LeadsFieldState();
}

class _LeadsFieldState extends State<LeadsField> {
  bool _focused = false;
  bool _showPw = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.label != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 7),
            child: Row(
              children: [
                Text(widget.label!,
                    style: AppTypography.bodySm.copyWith(
                        fontWeight: FontWeight.w600, color: AppColors.ink2)),
                if (widget.optional) ...[
                  const SizedBox(width: 6),
                  Text('· optional',
                      style: AppTypography.bodySm.copyWith(
                          color: AppColors.ink3, fontWeight: FontWeight.w500)),
                ],
              ],
            ),
          ),
        Focus(
          onFocusChange: (v) => setState(() => _focused = v),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: AppTheme.radiusSm,
              border: Border.all(
                color: _focused ? AppColors.orange : AppColors.line,
                width: _focused ? 2 : 1,
              ),
            ),
            child: TextField(
              controller: widget.controller,
              keyboardType: widget.keyboardType,
              obscureText: widget.obscureText && !_showPw,
              onChanged: widget.onChanged,
              maxLines: widget.obscureText ? 1 : widget.maxLines,
              style: AppTypography.body.copyWith(color: AppColors.ink),
              decoration: InputDecoration(
                hintText: widget.placeholder,
                hintStyle:
                    AppTypography.body.copyWith(color: AppColors.ink3),
                prefixIcon: widget.prefixIcon != null
                    ? Padding(
                        padding: const EdgeInsets.only(left: 14, right: 10),
                        child: widget.prefixIcon,
                      )
                    : null,
                prefixIconConstraints:
                    const BoxConstraints(minWidth: 44, minHeight: 44),
                suffixIcon: widget.obscureText
                    ? IconButton(
                        icon: Icon(
                          _showPw
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                          color: AppColors.ink3,
                          size: 20,
                        ),
                        onPressed: () =>
                            setState(() => _showPw = !_showPw),
                      )
                    : widget.suffixIcon,
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
              ),
            ),
          ),
        ),
        if (widget.hint != null)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(widget.hint!,
                style: AppTypography.caption),
          ),
      ],
    );
  }
}

// ─── Badge ────────────────────────────────────────────────────────────────────

enum BadgeTone { neutral, red, gold, ok, warn, info, danger }

class AppBadge extends StatelessWidget {
  final String label;
  final BadgeTone tone;
  final Widget? icon;
  final bool small;

  const AppBadge({
    super.key,
    required this.label,
    this.tone = BadgeTone.neutral,
    this.icon,
    this.small = false,
  });

  @override
  Widget build(BuildContext context) {
    Color fg;
    Color bg;

    switch (tone) {
      case BadgeTone.neutral:
        fg = AppColors.ink2;
        bg = AppColors.bg2;
      case BadgeTone.red:
        fg = AppColors.orange;
        bg = AppColors.orange.withOpacity(0.12);
      case BadgeTone.gold:
        fg = AppColors.goldDeep;
        bg = AppColors.gold.withOpacity(0.2);
      case BadgeTone.ok:
        fg = AppColors.ok;
        bg = AppColors.okBg;
      case BadgeTone.warn:
        fg = AppColors.warn;
        bg = AppColors.warnBg;
      case BadgeTone.info:
        fg = AppColors.info;
        bg = AppColors.infoBg;
      case BadgeTone.danger:
        fg = AppColors.danger;
        bg = AppColors.dangerBg;
    }

    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: small ? 9 : 11, vertical: small ? 3 : 5),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: AppTheme.radiusPill,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[icon!, const SizedBox(width: 5)],
          Text(label,
              style: AppTypography.caption.copyWith(
                color: fg,
                fontWeight: FontWeight.w700,
                fontSize: small ? 11.5 : 12.5,
                letterSpacing: 0.2,
              )),
        ],
      ),
    );
  }
}

// ─── Card ─────────────────────────────────────────────────────────────────────

class LeadsCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  final VoidCallback? onTap;
  final bool raised;
  final BorderRadius? borderRadius;
  final Color? color;
  final Border? border;

  const LeadsCard({
    super.key,
    required this.child,
    this.padding,
    this.onTap,
    this.raised = false,
    this.borderRadius,
    this.color,
    this.border,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: padding ?? const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color ?? AppColors.card,
          borderRadius: borderRadius ?? AppTheme.radiusLg,
          border: border,
          boxShadow: [raised ? AppTheme.shadowMd : AppTheme.shadowSm],
        ),
        child: child,
      ),
    );
  }
}

// ─── Toggle ───────────────────────────────────────────────────────────────────

class LeadsToggle extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;

  const LeadsToggle({super.key, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 50,
        height: 30,
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          color: value ? AppColors.ok : AppColors.line,
          borderRadius: AppTheme.radiusPill,
        ),
        child: AnimatedAlign(
          duration: const Duration(milliseconds: 200),
          alignment: value ? Alignment.centerRight : Alignment.centerLeft,
          child: Container(
            width: 24,
            height: 24,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                    color: Colors.black26, blurRadius: 3, offset: Offset(0, 1))
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ─── Segmented Tabs ───────────────────────────────────────────────────────────

class LeadsSegTabs extends StatelessWidget {
  final List<({String id, String label})> tabs;
  final String value;
  final ValueChanged<String> onChange;

  const LeadsSegTabs({
    super.key,
    required this.tabs,
    required this.value,
    required this.onChange,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.bg2,
        borderRadius: AppTheme.radiusPill,
      ),
      child: Row(
        children: tabs.map((t) {
          final active = t.id == value;
          return Expanded(
            child: GestureDetector(
              onTap: () => onChange(t.id),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                height: 36,
                decoration: BoxDecoration(
                  color: active ? AppColors.card : Colors.transparent,
                  borderRadius: AppTheme.radiusPill,
                  boxShadow: active ? [AppTheme.shadowSm] : null,
                ),
                child: Center(
                  child: Text(t.label,
                      style: AppTypography.bodySm.copyWith(
                        fontWeight: FontWeight.w700,
                        color: active ? AppColors.ink : AppColors.ink3,
                      )),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

// ─── Divider with label ───────────────────────────────────────────────────────

class LeadsDivider extends StatelessWidget {
  final String? label;

  const LeadsDivider({super.key, this.label});

  @override
  Widget build(BuildContext context) {
    if (label == null) {
      return const Divider(color: AppColors.line, height: 1, thickness: 0.5);
    }
    return Row(
      children: [
        const Expanded(
            child:
                Divider(color: AppColors.line, height: 1, thickness: 0.5)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(label!,
              style: AppTypography.caption.copyWith(
                fontWeight: FontWeight.w600,
                color: AppColors.ink3,
              )),
        ),
        const Expanded(
            child:
                Divider(color: AppColors.line, height: 1, thickness: 0.5)),
      ],
    );
  }
}

// ─── Action Bar (sticky bottom) ───────────────────────────────────────────────

class LeadsActionBar extends StatelessWidget {
  final List<Widget> children;
  final bool solid;

  const LeadsActionBar({super.key, required this.children, this.solid = true});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
          20, 12, 20, 20 + MediaQuery.of(context).padding.bottom),
      decoration: BoxDecoration(
        color: solid ? AppColors.bg.withOpacity(0.92) : Colors.transparent,
        border: solid
            ? const Border(top: BorderSide(color: AppColors.line, width: 0.5))
            : null,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: children
            .expand((w) => [w, const SizedBox(height: 10)])
            .take(children.length * 2 - 1)
            .toList(),
      ),
    );
  }
}

// ─── Eyebrow label ────────────────────────────────────────────────────────────

class Eyebrow extends StatelessWidget {
  final String text;
  final Color? color;

  const Eyebrow(this.text, {super.key, this.color});

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toUpperCase(),
      style: AppTypography.eyebrow.copyWith(color: color ?? AppColors.goldDeep),
    );
  }
}

// ─── Crest widget ─────────────────────────────────────────────────────────────

class AppCrest extends StatelessWidget {
  final double size;
  final bool mono;

  const AppCrest({super.key, this.size = 64, this.mono = false});

  @override
  Widget build(BuildContext context) {
    if (!mono) {
      return Image.asset(
        'assets/images/leads-crest.png',
        width: size,
        height: size * 1.164,
        fit: BoxFit.contain,
      );
    }
    // Mono SVG-style shield crest (drawn with Flutter paths)
    return SizedBox(
      width: size,
      height: size * 1.164,
      child: CustomPaint(painter: _CrestPainter()),
    );
  }
}

class _CrestPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.6)
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final w = size.width;
    final h = size.height;

    // Shield outline
    final shieldPath = Path()
      ..moveTo(w * 0.08, h * 0.07)
      ..lineTo(w * 0.92, h * 0.07)
      ..lineTo(w * 0.92, h * 0.53)
      ..cubicTo(w * 0.92, h * 0.76, w * 0.73, h * 0.90, w * 0.50, h * 0.97)
      ..cubicTo(w * 0.27, h * 0.90, w * 0.08, h * 0.76, w * 0.08, h * 0.53)
      ..close();
    canvas.drawPath(shieldPath, paint);

    // Left chevron
    paint.strokeWidth = 6;
    final lPath = Path()
      ..moveTo(w * 0.30, h * 0.38)
      ..lineTo(w * 0.52, h * 0.38)
      ..lineTo(w * 0.34, h * 0.57)
      ..lineTo(w * 0.52, h * 0.57)
      ..lineTo(w * 0.30, h * 0.79);
    canvas.drawPath(lPath, paint);

    // Right chevron
    paint.color = Colors.white.withOpacity(0.35);
    final rPath = Path()
      ..moveTo(w * 0.52, h * 0.38)
      ..lineTo(w * 0.74, h * 0.38)
      ..lineTo(w * 0.56, h * 0.57)
      ..lineTo(w * 0.74, h * 0.57)
      ..lineTo(w * 0.52, h * 0.79);
    canvas.drawPath(rPath, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ─── Member Card ──────────────────────────────────────────────────────────────

class MemberCard extends ConsumerWidget {
  final String name;
  final String tier;
  final String memberId;
  final String since;

  const MemberCard({
    super.key,
    required this.name,
    required this.tier,
    required this.memberId,
    required this.since,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      height: 196,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1E3257), Color(0xFF0C1626)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: AppTheme.radiusXl,
        boxShadow: [AppTheme.shadowLg],
      ),
      child: Stack(
        children: [
          // Orange accent sweep
          Positioned(
            right: -20,
            top: -20,
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  colors: [
                    AppColors.orange.withOpacity(0.35),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          // Crest watermark
          Positioned(
            right: 16,
            bottom: 16,
            child: const AppCrest(size: 56, mono: true),
          ),
          // Content
          Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const AppCrest(size: 28),
                    const SizedBox(width: 10),
                    Text('LEADS SPORTS CLUB',
                        style: AppTypography.uiFont.copyWith(
                            color: Colors.white70,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.5)),
                  ],
                ),
                const Spacer(),
                Text(name,
                    style: AppTypography.display3.copyWith(
                        color: Colors.white, fontSize: 20)),
                const SizedBox(height: 4),
                Text(tier,
                    style: AppTypography.caption
                        .copyWith(color: AppColors.gold)),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(memberId,
                        style: AppTypography.mono
                            .copyWith(color: Colors.white, fontSize: 12)),
                    Text('SINCE $since',
                        style: AppTypography.caption
                            .copyWith(color: Colors.white54, fontSize: 10)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Copy Row (bank details) ──────────────────────────────────────────────────

class CopyRow extends StatefulWidget {
  final String label;
  final String value;

  const CopyRow({super.key, required this.label, required this.value});

  @override
  State<CopyRow> createState() => _CopyRowState();
}

class _CopyRowState extends State<CopyRow> {
  bool _copied = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        await Clipboard.setData(ClipboardData(text: widget.value));
        setState(() => _copied = true);
        Future.delayed(const Duration(seconds: 2),
            () => mounted ? setState(() => _copied = false) : null);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.label,
                      style: AppTypography.caption),
                  const SizedBox(height: 2),
                  Text(widget.value,
                      style: AppTypography.body.copyWith(
                          fontWeight: FontWeight.w600)),
                ],
              ),
            ),
            Icon(
              _copied ? Icons.check_circle : Icons.copy_rounded,
              size: 18,
              color: _copied ? AppColors.ok : AppColors.ink3,
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Upload Tile ─────────────────────────────────────────────────────────────

class UploadTile extends StatefulWidget {
  final String label;
  final String hint;

  const UploadTile({super.key, required this.label, this.hint = 'JPG, PNG or PDF'});

  @override
  State<UploadTile> createState() => _UploadTileState();
}

class _UploadTileState extends State<UploadTile> {
  bool _uploaded = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => setState(() => _uploaded = !_uploaded),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 14),
        decoration: BoxDecoration(
          color: _uploaded ? AppColors.okBg : AppColors.card,
          borderRadius: AppTheme.radiusMd,
          border: Border.all(
            color: _uploaded ? AppColors.ok : AppColors.line,
            width: 1.5,
            style: BorderStyle.solid,
          ),
        ),
        child: Row(
          children: [
            Icon(
              _uploaded ? Icons.check_circle_rounded : Icons.upload_file_rounded,
              color: _uploaded ? AppColors.ok : AppColors.ink3,
              size: 22,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.label,
                      style: AppTypography.bodyMd.copyWith(
                          fontWeight: FontWeight.w600)),
                  Text(_uploaded ? 'Uploaded ✓' : widget.hint,
                      style: AppTypography.caption.copyWith(
                          color: _uploaded
                              ? AppColors.ok
                              : AppColors.ink3)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
