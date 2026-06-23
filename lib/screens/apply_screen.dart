import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../theme/colors.dart';
import '../theme/typography.dart';
import '../theme/theme.dart';
import '../widgets/app_widgets.dart';
import '../data/mock_data.dart';

class ApplyScreen extends ConsumerStatefulWidget {
  const ApplyScreen({super.key});

  @override
  ConsumerState<ApplyScreen> createState() => _ApplyScreenState();
}

class _ApplyScreenState extends ConsumerState<ApplyScreen> {
  int _step = 0;
  String _plan = 'individual';
  bool _agreed = false;
  List<Map<String, String>> _family = [
    {'name': '', 'relation': '', 'dob': '', 'id': ''}
  ];

  late final TextEditingController _nameCtrl;
  late final TextEditingController _emailCtrl;
  late final TextEditingController _phoneCtrl;
  late final TextEditingController _dobCtrl;
  late final TextEditingController _addrCtrl;
  late final TextEditingController _cityCtrl;
  late final TextEditingController _govCtrl;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController();
    _emailCtrl = TextEditingController();
    _phoneCtrl = TextEditingController();
    _dobCtrl = TextEditingController();
    _addrCtrl = TextEditingController();
    _cityCtrl = TextEditingController();
    _govCtrl = TextEditingController();
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _dobCtrl.dispose();
    _addrCtrl.dispose();
    _cityCtrl.dispose();
    _govCtrl.dispose();
    super.dispose();
  }

  List<String> get _stepNames => _plan == 'family'
      ? ['Personal Info', 'Documents', 'Family', 'Review']
      : ['Personal Info', 'Documents', 'Review'];

  int get _maxSteps => _stepNames.length;

  Widget _buildStepIndicator() {
    return Column(
      children: [
        Row(
          children: List.generate(_maxSteps * 2 - 1, (i) {
            if (i.isOdd) {
              final stepIndex = i ~/ 2;
              return Expanded(
                child: Container(
                  height: 1,
                  color: stepIndex < _step ? AppColors.ok : AppColors.line,
                ),
              );
            }
            final stepIndex = i ~/ 2;
            if (stepIndex < _step) {
              return Container(
                width: 32,
                height: 32,
                decoration: const BoxDecoration(
                  color: AppColors.ok,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check, color: Colors.white, size: 16),
              );
            } else if (stepIndex == _step) {
              return Container(
                width: 32,
                height: 32,
                decoration: const BoxDecoration(
                  color: AppColors.orange,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    '${stepIndex + 1}',
                    style: AppTypography.bodySm.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              );
            } else {
              return Container(
                width: 32,
                height: 32,
                decoration: const BoxDecoration(
                  color: AppColors.bg2,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    '${stepIndex + 1}',
                    style: AppTypography.bodySm.copyWith(
                      color: AppColors.ink3,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              );
            }
          }),
        ),
        const SizedBox(height: 8),
        Row(
          children: List.generate(_maxSteps * 2 - 1, (i) {
            if (i.isOdd) {
              return const Expanded(child: SizedBox());
            }
            final stepIndex = i ~/ 2;
            return Expanded(
              child: Text(
                _stepNames[stepIndex],
                style: AppTypography.caption,
                textAlign: TextAlign.center,
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget _buildPersonalInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LeadsField(
          label: 'Full Name',
          placeholder: 'Karim Hassan',
          controller: _nameCtrl,
        ),
        const SizedBox(height: 14),
        LeadsField(
          label: 'Email',
          placeholder: 'karim@example.com',
          controller: _emailCtrl,
          keyboardType: TextInputType.emailAddress,
        ),
        const SizedBox(height: 14),
        LeadsField(
          label: 'Mobile',
          placeholder: '+20 100 000 0000',
          controller: _phoneCtrl,
          keyboardType: TextInputType.phone,
        ),
        const SizedBox(height: 14),
        LeadsField(
          label: 'Date of Birth',
          placeholder: 'DD / MM / YYYY',
          controller: _dobCtrl,
        ),
        const SizedBox(height: 14),
        Text('Gender', style: AppTypography.bodyMd.copyWith(fontWeight: FontWeight.w600, color: AppColors.ink2)),
        const SizedBox(height: 7),
        DropdownButtonFormField<String?>(
          value: null,
          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.card,
            border: OutlineInputBorder(
              borderRadius: AppTheme.radiusSm,
              borderSide: const BorderSide(color: AppColors.line),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: AppTheme.radiusSm,
              borderSide: const BorderSide(color: AppColors.line),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          ),
          hint: Text('Select gender', style: AppTypography.bodyMd.copyWith(color: AppColors.ink3)),
          items: ['Male', 'Female', 'Prefer not to say']
              .map((g) => DropdownMenuItem<String?>(value: g, child: Text(g, style: AppTypography.bodyMd)))
              .toList(),
          onChanged: (_) {},
        ),
        const SizedBox(height: 14),
        LeadsField(
          label: 'Address',
          placeholder: '14 Gezira St., Zamalek',
          controller: _addrCtrl,
          maxLines: 2,
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: LeadsField(
                label: 'City',
                placeholder: 'Cairo',
                controller: _cityCtrl,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: LeadsField(
                label: 'Governorate',
                placeholder: 'Cairo',
                controller: _govCtrl,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDocuments() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.infoBg,
            borderRadius: AppTheme.radiusMd,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.info_outline, color: AppColors.info, size: 18),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Upload clear scans. Accepted: JPG, PNG, PDF (max 5 MB each).',
                  style: AppTypography.bodySm.copyWith(color: AppColors.info),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const UploadTile(label: 'National ID — Front', hint: 'JPG, PNG or PDF'),
        const SizedBox(height: 12),
        const UploadTile(label: 'National ID — Back', hint: 'JPG, PNG or PDF'),
        const SizedBox(height: 12),
        const UploadTile(label: 'Proof of Residence', hint: 'Utility bill or bank statement'),
      ],
    );
  }

  Widget _buildFamily() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Family Members', style: AppTypography.titleMd),
        const SizedBox(height: 6),
        Text(
          'Add all family members included in your plan.',
          style: AppTypography.bodyMd.copyWith(color: AppColors.ink2),
        ),
        const SizedBox(height: 20),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: _family.length,
          itemBuilder: (context, i) {
            return Column(
              children: [
                LeadsCard(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Member ${i + 1}', style: AppTypography.titleSm),
                          IconButton(
                            icon: Icon(
                              Icons.delete_outline,
                              color: _family.length > 1 ? AppColors.danger : AppColors.ink3,
                            ),
                            onPressed: _family.length > 1
                                ? () => setState(() => _family.removeAt(i))
                                : null,
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      LeadsField(label: 'Full Name', placeholder: 'Name'),
                      const SizedBox(height: 10),
                      Text(
                        'Relation',
                        style: AppTypography.bodySm.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppColors.ink2,
                        ),
                      ),
                      const SizedBox(height: 7),
                      DropdownButtonFormField<String?>(
                        value: null,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: AppColors.bg,
                          border: OutlineInputBorder(
                            borderRadius: AppTheme.radiusSm,
                            borderSide: const BorderSide(color: AppColors.line),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: AppTheme.radiusSm,
                            borderSide: const BorderSide(color: AppColors.line),
                          ),
                          contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                        ),
                        hint: Text('Select relation', style: AppTypography.bodyMd.copyWith(color: AppColors.ink3)),
                        items: ['Wife', 'Husband', 'Son', 'Daughter']
                            .map((r) => DropdownMenuItem<String?>(value: r, child: Text(r, style: AppTypography.bodyMd)))
                            .toList(),
                        onChanged: (_) {},
                      ),
                      const SizedBox(height: 10),
                      LeadsField(label: 'Date of Birth', placeholder: 'DD/MM/YYYY'),
                      const SizedBox(height: 10),
                      LeadsField(label: 'National ID', placeholder: 'XXXX XXXX XXXX XXXX'),
                      const SizedBox(height: 10),
                      const UploadTile(label: 'ID Document', hint: 'JPG, PNG or PDF'),
                    ],
                  ),
                ),
                if (i < _family.length - 1) const SizedBox(height: 12),
              ],
            );
          },
        ),
        const SizedBox(height: 16),
        LeadsBtn(
          label: '+ Add Family Member',
          variant: BtnVariant.outline,
          onTap: () => setState(() => _family.add({'name': '', 'relation': '', 'dob': '', 'id': ''})),
        ),
      ],
    );
  }

  Widget _reviewRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppTypography.bodySm.copyWith(color: AppColors.ink3)),
          Text(value, style: AppTypography.bodyMd.copyWith(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _buildReview() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LeadsCard(
          raised: true,
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Eyebrow('Application Summary'),
              const SizedBox(height: 16),
              _reviewRow('Full Name', 'Karim Hassan'),
              _reviewRow('Email', 'karim.hassan@example.com'),
              _reviewRow('Mobile', '+20 100 234 5678'),
              _reviewRow('Date of Birth', '18 Apr 1992'),
              _reviewRow('Plan', _plan == 'family' ? 'Family' : 'Individual'),
              if (_plan == 'family') _reviewRow('Family Members', '${_family.length} added'),
              _reviewRow('Documents', '3 uploaded'),
            ],
          ),
        ),
        const SizedBox(height: 20),
        LeadsCard(
          color: AppColors.warnBg,
          border: Border.all(color: AppColors.warn.withOpacity(0.3)),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.gavel_rounded, color: AppColors.warn, size: 18),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'By submitting you agree to the Leads Sports Club Membership Terms and Code of Conduct.',
                  style: AppTypography.bodySm.copyWith(color: AppColors.warn),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            LeadsToggle(
              value: _agreed,
              onChanged: (v) => setState(() => _agreed = v),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'I agree to the membership terms and conditions.',
                style: AppTypography.bodyMd,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStepContent() {
    if (_step == 0) return _buildPersonalInfo();
    if (_step == 1) return _buildDocuments();
    if (_plan == 'family' && _step == 2) return _buildFamily();
    return _buildReview();
  }

  @override
  Widget build(BuildContext context) {
    final isLastStep = _step == _maxSteps - 1;

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: LeadsAppBar(
        title: 'Apply for Membership',
        onBack: () {
          if (_step > 0) {
            setState(() => _step--);
          } else {
            context.pop();
          }
        },
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  LeadsSegTabs(
                    tabs: const [
                      (id: 'individual', label: 'Individual'),
                      (id: 'family', label: 'Family'),
                    ],
                    value: _plan,
                    onChange: (v) => setState(() {
                      _plan = v;
                      _step = 0;
                    }),
                  ),
                  const SizedBox(height: 20),
                  _buildStepIndicator(),
                  const SizedBox(height: 24),
                  _buildStepContent(),
                ],
              ),
            ),
          ),
          LeadsActionBar(
            children: [
              if (!isLastStep)
                LeadsBtn(
                  label: 'Continue',
                  variant: BtnVariant.primary,
                  onTap: () => setState(() => _step++),
                  iconRight: const Icon(Icons.arrow_forward_rounded, color: Colors.white, size: 18),
                )
              else
                LeadsBtn(
                  label: 'Submit Application',
                  variant: BtnVariant.gold,
                  disabled: !_agreed,
                  onTap: () => context.go('/dashboard'),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
