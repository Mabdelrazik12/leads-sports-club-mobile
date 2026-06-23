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

// ─── Constants ────────────────────────────────────────────────────────────────

const _categories = [
  'Health & Nutrition',
  'Apparel',
  'Cars & Vehicles',
  'Match Tickets',
  'Services',
  'Sports Gear',
  'Fitness Equipment',
  'Bikes & Cycles',
  'Electronics',
  'Footwear',
  'Books & Media',
  'Memorabilia',
];

const _conditions = ['New', 'Like New', 'Good', 'Fair'];
const _locations = ['Zamalek', 'Sheikh Zayed', 'Nasr City', 'Maadi', 'Online'];
const _contactPrefs = ['WhatsApp', 'Call', 'In-App Chat'];

// ─── Marketplace List Screen ──────────────────────────────────────────────────

class MarketplaceListScreen extends ConsumerStatefulWidget {
  const MarketplaceListScreen({super.key});

  @override
  ConsumerState<MarketplaceListScreen> createState() =>
      _MarketplaceListScreenState();
}

class _MarketplaceListScreenState
    extends ConsumerState<MarketplaceListScreen> {
  int _step = 0;
  bool _isPosted = false;

  // Form state
  String _title = '';
  String _category = '';
  String _condition = '';
  String _description = '';
  String _price = '';
  bool _negotiable = false;
  String _location = '';
  String _contactPref = '';

  final _titleCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _priceCtrl = TextEditingController();

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    _priceCtrl.dispose();
    super.dispose();
  }

  bool get _canAdvanceStep0 =>
      _title.isNotEmpty && _category.isNotEmpty && _condition.isNotEmpty;

  bool get _canAdvanceStep1 => _price.isNotEmpty;

  bool get _canPost =>
      _location.isNotEmpty && _contactPref.isNotEmpty;

  void _postListing() {
    final priceVal = double.tryParse(_price) ?? 0;
    final listing = MarketplaceListing(
      id: DateTime.now().millisecondsSinceEpoch % 100000,
      cat: _category,
      title: _title,
      price: priceVal,
      negotiable: _negotiable,
      loc: '$_location Branch',
      cond: _condition,
      seller: MockData.guest.name,
      views: 0,
      likes: 0,
    );
    ref.read(appProvider.notifier).addMyListing(listing);
    setState(() => _isPosted = true);
  }

  @override
  Widget build(BuildContext context) {
    if (_isPosted) {
      return _PostedSuccessScreen(onBack: () => context.go('/marketplace'));
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: LeadsAppBar(
        title: 'List an Item',
        onBack: () {
          if (_step > 0) {
            setState(() => _step--);
          } else {
            context.pop();
          }
        },
        trailing: _StepIndicator(current: _step, total: 3),
      ),
      bottomNavigationBar: LeadsActionBar(
        children: [
          if (_step < 2)
            LeadsBtn(
              label: 'Next',
              variant: BtnVariant.primary,
              disabled:
                  _step == 0 ? !_canAdvanceStep0 : !_canAdvanceStep1,
              icon: const Icon(Icons.arrow_forward_rounded,
                  color: Colors.white, size: 20),
              onTap: _step == 0
                  ? (_canAdvanceStep0
                      ? () => setState(() => _step++)
                      : null)
                  : (_canAdvanceStep1
                      ? () => setState(() => _step++)
                      : null),
            )
          else
            LeadsBtn(
              label: 'Post Listing',
              variant: BtnVariant.primary,
              disabled: !_canPost,
              icon: const Icon(Icons.check_rounded,
                  color: Colors.white, size: 20),
              onTap: _canPost ? _postListing : null,
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          child: _step == 0
              ? _Step1Details(
                  key: const ValueKey('step1'),
                  titleCtrl: _titleCtrl,
                  descCtrl: _descCtrl,
                  selectedCategory: _category,
                  selectedCondition: _condition,
                  onTitleChanged: (v) => setState(() => _title = v),
                  onCategoryChanged: (v) => setState(() => _category = v),
                  onConditionChanged: (v) =>
                      setState(() => _condition = v),
                  onDescChanged: (v) => setState(() => _description = v),
                )
              : _step == 1
                  ? _Step2Price(
                      key: const ValueKey('step2'),
                      priceCtrl: _priceCtrl,
                      negotiable: _negotiable,
                      title: _title,
                      category: _category,
                      condition: _condition,
                      onPriceChanged: (v) => setState(() => _price = v),
                      onNegotiableChanged: (v) =>
                          setState(() => _negotiable = v),
                    )
                  : _Step3Location(
                      key: const ValueKey('step3'),
                      selectedLocation: _location,
                      selectedContact: _contactPref,
                      title: _title,
                      category: _category,
                      condition: _condition,
                      price: _price,
                      negotiable: _negotiable,
                      description: _description,
                      onLocationChanged: (v) =>
                          setState(() => _location = v),
                      onContactChanged: (v) =>
                          setState(() => _contactPref = v),
                    ),
        ),
      ),
    );
  }
}

// ─── Step indicator ───────────────────────────────────────────────────────────

class _StepIndicator extends StatelessWidget {
  final int current;
  final int total;

  const _StepIndicator({required this.current, required this.total});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(total, (i) {
          return Container(
            width: i == current ? 18 : 8,
            height: 8,
            margin: const EdgeInsets.only(left: 4),
            decoration: BoxDecoration(
              color: i == current
                  ? AppColors.orange
                  : i < current
                      ? AppColors.ok
                      : AppColors.bg2,
              borderRadius: AppTheme.radiusPill,
            ),
          );
        }),
      ),
    );
  }
}

// ─── Step 1: Details ─────────────────────────────────────────────────────────

class _Step1Details extends StatelessWidget {
  final TextEditingController titleCtrl;
  final TextEditingController descCtrl;
  final String selectedCategory;
  final String selectedCondition;
  final ValueChanged<String> onTitleChanged;
  final ValueChanged<String> onCategoryChanged;
  final ValueChanged<String> onConditionChanged;
  final ValueChanged<String> onDescChanged;

  const _Step1Details({
    super.key,
    required this.titleCtrl,
    required this.descCtrl,
    required this.selectedCategory,
    required this.selectedCondition,
    required this.onTitleChanged,
    required this.onCategoryChanged,
    required this.onConditionChanged,
    required this.onDescChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Eyebrow('Step 1 of 3'),
        const SizedBox(height: 4),
        Text('Item Details', style: AppTypography.display3),
        const SizedBox(height: 20),

        // Title field
        LeadsField(
          label: 'Title',
          placeholder: 'e.g. Wilson Pro Staff Tennis Racket',
          controller: titleCtrl,
          onChanged: onTitleChanged,
        ),

        const SizedBox(height: 20),

        // Category
        Text('Category',
            style: AppTypography.bodySm
                .copyWith(fontWeight: FontWeight.w600, color: AppColors.ink2)),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _categories.map((cat) {
            final selected = cat == selectedCategory;
            return GestureDetector(
              onTap: () => onCategoryChanged(cat),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                padding: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: selected ? AppColors.orange : AppColors.bg2,
                  borderRadius: AppTheme.radiusPill,
                  border: Border.all(
                    color: selected
                        ? AppColors.orange
                        : Colors.transparent,
                  ),
                ),
                child: Text(
                  cat,
                  style: AppTypography.bodySm.copyWith(
                    fontWeight: FontWeight.w600,
                    color: selected ? Colors.white : AppColors.ink2,
                  ),
                ),
              ),
            );
          }).toList(),
        ),

        const SizedBox(height: 20),

        // Condition
        Text('Condition',
            style: AppTypography.bodySm
                .copyWith(fontWeight: FontWeight.w600, color: AppColors.ink2)),
        const SizedBox(height: 10),
        Row(
          children: _conditions.asMap().entries.map((entry) {
            final cond = entry.value;
            final isLast = entry.key == _conditions.length - 1;
            final selected = cond == selectedCondition;
            return Expanded(
              child: Padding(
                padding: EdgeInsets.only(right: isLast ? 0 : 8),
                child: GestureDetector(
                  onTap: () => onConditionChanged(cond),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    height: 40,
                    decoration: BoxDecoration(
                      color: selected ? AppColors.navy : AppColors.bg2,
                      borderRadius: AppTheme.radiusSm,
                    ),
                    child: Center(
                      child: Text(
                        cond,
                        style: AppTypography.bodySm.copyWith(
                          fontWeight: FontWeight.w700,
                          color:
                              selected ? Colors.white : AppColors.ink2,
                          fontSize: 12,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),

        const SizedBox(height: 20),

        // Description
        LeadsField(
          label: 'Description',
          placeholder:
              'Describe your item — condition details, reason for selling, etc.',
          controller: descCtrl,
          maxLines: 3,
          onChanged: onDescChanged,
          optional: true,
        ),

        const SizedBox(height: 20),

        // Photo upload placeholder
        Container(
          height: 120,
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.bg,
            borderRadius: AppTheme.radiusMd,
            border: Border.all(
              color: AppColors.line,
              width: 1.5,
              style: BorderStyle.solid,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.add_photo_alternate_outlined,
                  size: 32, color: AppColors.ink3),
              const SizedBox(height: 8),
              Text('Add Photos',
                  style: AppTypography.bodyMd
                      .copyWith(color: AppColors.ink2, fontWeight: FontWeight.w600)),
              const SizedBox(height: 2),
              Text('Tap to upload (optional)',
                  style: AppTypography.caption),
            ],
          ),
        ),

        const SizedBox(height: 20),
      ],
    );
  }
}

// ─── Step 2: Price ────────────────────────────────────────────────────────────

class _Step2Price extends StatelessWidget {
  final TextEditingController priceCtrl;
  final bool negotiable;
  final String title;
  final String category;
  final String condition;
  final ValueChanged<String> onPriceChanged;
  final ValueChanged<bool> onNegotiableChanged;

  const _Step2Price({
    super.key,
    required this.priceCtrl,
    required this.negotiable,
    required this.title,
    required this.category,
    required this.condition,
    required this.onPriceChanged,
    required this.onNegotiableChanged,
  });

  @override
  Widget build(BuildContext context) {
    final priceVal = double.tryParse(priceCtrl.text) ?? 0;
    final hasPrice = priceCtrl.text.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Eyebrow('Step 2 of 3'),
        const SizedBox(height: 4),
        Text('Set Your Price', style: AppTypography.display3),
        const SizedBox(height: 20),

        // Price field
        LeadsField(
          label: 'Price (EGP)',
          placeholder: '0',
          controller: priceCtrl,
          keyboardType: TextInputType.number,
          onChanged: onPriceChanged,
          prefixIcon: const Icon(Icons.attach_money_rounded,
              color: AppColors.ink3, size: 20),
        ),

        const SizedBox(height: 20),

        // Negotiable toggle
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.bg,
            borderRadius: AppTheme.radiusMd,
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Open to offers',
                        style: AppTypography.bodyMd
                            .copyWith(fontWeight: FontWeight.w600)),
                    Text('Buyers can negotiate the price',
                        style: AppTypography.caption
                            .copyWith(color: AppColors.ink3)),
                  ],
                ),
              ),
              LeadsToggle(
                value: negotiable,
                onChanged: onNegotiableChanged,
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        // Info note
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.infoBg,
            borderRadius: AppTheme.radiusMd,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.lightbulb_outline_rounded,
                  color: AppColors.info, size: 18),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Items with flexible pricing get 30% more views',
                  style: AppTypography.bodySm
                      .copyWith(color: AppColors.info),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 24),

        // Live price preview
        if (hasPrice) ...[
          Text('Preview',
              style: AppTypography.bodySm
                  .copyWith(fontWeight: FontWeight.w600, color: AppColors.ink2)),
          const SizedBox(height: 10),
          _MiniListingPreview(
            title: title.isEmpty ? 'Your item title' : title,
            category: category.isEmpty ? 'Category' : category,
            condition: condition.isEmpty ? 'Condition' : condition,
            price: priceVal,
            negotiable: negotiable,
          ),
        ],

        const SizedBox(height: 20),
      ],
    );
  }
}

// ─── Mini listing preview ────────────────────────────────────────────────────

class _MiniListingPreview extends StatelessWidget {
  final String title;
  final String category;
  final String condition;
  final double price;
  final bool negotiable;

  const _MiniListingPreview({
    required this.title,
    required this.category,
    required this.condition,
    required this.price,
    required this.negotiable,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: AppTheme.radiusLg,
        border: Border.all(color: AppColors.orange.withOpacity(0.4), width: 1.5),
        boxShadow: [AppTheme.shadowSm],
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: AppColors.bg2,
              borderRadius: AppTheme.radiusSm,
            ),
            child: const Center(
              child: Icon(Icons.image_outlined, color: AppColors.ink3, size: 28),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.bodyMd
                        .copyWith(fontWeight: FontWeight.w700)),
                const SizedBox(height: 4),
                Row(
                  children: [
                    AppBadge(label: category, tone: BadgeTone.info, small: true),
                    const SizedBox(width: 6),
                    AppBadge(label: condition, tone: BadgeTone.neutral, small: true),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(
                      formatMoney(price, 'EGP'),
                      style: AppTypography.titleMd
                          .copyWith(color: AppColors.orange),
                    ),
                    if (negotiable) ...[
                      const SizedBox(width: 8),
                      Text('· Negotiable',
                          style: AppTypography.caption
                              .copyWith(color: AppColors.ink3)),
                    ],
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

// ─── Step 3: Location ─────────────────────────────────────────────────────────

class _Step3Location extends StatelessWidget {
  final String selectedLocation;
  final String selectedContact;
  final String title;
  final String category;
  final String condition;
  final String price;
  final bool negotiable;
  final String description;
  final ValueChanged<String> onLocationChanged;
  final ValueChanged<String> onContactChanged;

  const _Step3Location({
    super.key,
    required this.selectedLocation,
    required this.selectedContact,
    required this.title,
    required this.category,
    required this.condition,
    required this.price,
    required this.negotiable,
    required this.description,
    required this.onLocationChanged,
    required this.onContactChanged,
  });

  @override
  Widget build(BuildContext context) {
    final priceVal = double.tryParse(price) ?? 0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Eyebrow('Step 3 of 3'),
        const SizedBox(height: 4),
        Text('Location & Contact', style: AppTypography.display3),
        const SizedBox(height: 20),

        // Location chips
        Text('Branch / Location',
            style: AppTypography.bodySm
                .copyWith(fontWeight: FontWeight.w600, color: AppColors.ink2)),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _locations.map((loc) {
            final selected = loc == selectedLocation;
            return GestureDetector(
              onTap: () => onLocationChanged(loc),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                padding: const EdgeInsets.symmetric(
                    horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: selected ? AppColors.orange : AppColors.bg2,
                  borderRadius: AppTheme.radiusPill,
                  border: Border.all(
                    color: selected
                        ? AppColors.orange
                        : Colors.transparent,
                  ),
                ),
                child: Text(
                  loc,
                  style: AppTypography.bodySm.copyWith(
                    fontWeight: FontWeight.w600,
                    color: selected ? Colors.white : AppColors.ink2,
                  ),
                ),
              ),
            );
          }).toList(),
        ),

        const SizedBox(height: 20),

        // Contact preference chips
        Text('Contact Preference',
            style: AppTypography.bodySm
                .copyWith(fontWeight: FontWeight.w600, color: AppColors.ink2)),
        const SizedBox(height: 10),
        Row(
          children: _contactPrefs.asMap().entries.map((entry) {
            final pref = entry.value;
            final isLast = entry.key == _contactPrefs.length - 1;
            final selected = pref == selectedContact;
            return Expanded(
              child: Padding(
                padding: EdgeInsets.only(right: isLast ? 0 : 8),
                child: GestureDetector(
                  onTap: () => onContactChanged(pref),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    height: 44,
                    decoration: BoxDecoration(
                      color: selected ? AppColors.navy : AppColors.bg2,
                      borderRadius: AppTheme.radiusSm,
                    ),
                    child: Center(
                      child: Text(
                        pref,
                        style: AppTypography.bodySm.copyWith(
                          fontWeight: FontWeight.w700,
                          color: selected ? Colors.white : AppColors.ink2,
                          fontSize: 12,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),

        const SizedBox(height: 24),

        // Review summary card
        Text('Review Summary',
            style: AppTypography.bodySm
                .copyWith(fontWeight: FontWeight.w600, color: AppColors.ink2)),
        const SizedBox(height: 10),

        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: AppTheme.radiusLg,
            border: Border.all(color: AppColors.line),
            boxShadow: [AppTheme.shadowSm],
          ),
          child: Column(
            children: [
              _ReviewRow(label: 'Title', value: title.isEmpty ? '—' : title),
              _ReviewRow(
                  label: 'Category', value: category.isEmpty ? '—' : category),
              _ReviewRow(
                  label: 'Condition',
                  value: condition.isEmpty ? '—' : condition),
              _ReviewRow(
                  label: 'Price',
                  value: price.isEmpty
                      ? '—'
                      : formatMoney(priceVal, 'EGP')),
              _ReviewRow(
                  label: 'Negotiable', value: negotiable ? 'Yes' : 'No'),
              if (description.isNotEmpty)
                _ReviewRow(label: 'Description', value: description),
              _ReviewRow(
                  label: 'Location',
                  value: selectedLocation.isEmpty
                      ? '—'
                      : '$selectedLocation Branch'),
              _ReviewRow(
                  label: 'Contact',
                  value: selectedContact.isEmpty ? '—' : selectedContact,
                  isLast: true),
            ],
          ),
        ),

        const SizedBox(height: 20),
      ],
    );
  }
}

// ─── Review row ───────────────────────────────────────────────────────────────

class _ReviewRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isLast;

  const _ReviewRow({
    required this.label,
    required this.value,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 90,
                child: Text(label, style: AppTypography.caption),
              ),
              Expanded(
                child: Text(value,
                    style: AppTypography.bodyMd
                        .copyWith(fontWeight: FontWeight.w600)),
              ),
            ],
          ),
        ),
        if (!isLast)
          const Divider(color: AppColors.line, height: 1),
      ],
    );
  }
}

// ─── Posted Success Screen ────────────────────────────────────────────────────

class _PostedSuccessScreen extends StatelessWidget {
  final VoidCallback onBack;

  const _PostedSuccessScreen({required this.onBack});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: const BoxDecoration(
                    color: AppColors.okBg,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.check_circle_rounded,
                      color: AppColors.ok, size: 44),
                ),
                const SizedBox(height: 24),
                Text('Listing Posted!', style: AppTypography.display2),
                const SizedBox(height: 12),
                Text(
                  'Your item is now visible to 500+ club members',
                  style: AppTypography.body.copyWith(color: AppColors.ink2),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 36),
                LeadsBtn(
                  label: 'Back to Marketplace',
                  variant: BtnVariant.primary,
                  onTap: onBack,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
