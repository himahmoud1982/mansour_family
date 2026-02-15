import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mansour_family/features/funds/data/models/fund_model.dart';
import 'package:mansour_family/features/funds/presentation/providers/fund_provider.dart';
import 'package:mansour_family/features/user/data/models/multilingual_name_model.dart';
import 'package:mansour_family/core/theme/app_theme.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

/// Edit Fund Screen - Admin Only
/// 
/// Allows admins to modify existing fund configuration and manifest.
/// Pre-fills form with existing fund data and updates via FundRepository.updateFund.
class EditFundScreen extends ConsumerStatefulWidget {
  final FundModel fundToEdit;

  const EditFundScreen({
    super.key,
    required this.fundToEdit,
  });

  @override
  ConsumerState<EditFundScreen> createState() => _EditFundScreenState();
}

class _EditFundScreenState extends ConsumerState<EditFundScreen> {
  final _formKey = GlobalKey<FormState>();
  final _scrollController = ScrollController();
  int _currentStep = 0;

  // Basic Info
  late TextEditingController _nameArController;
  late TextEditingController _nameEnController;
  late TextEditingController _descriptionController;
  late TextEditingController _monthlyFeeController;
  String _selectedIcon = '💰';

  // Fund Config
  bool _canLend = false;
  bool _hasMandatoryFee = false;
  bool _allowDonations = true;
  bool _requiresGuarantor = false;
  bool _distributesProfits = false;
  late TextEditingController _loanEligibilityMonthsController;

  // Fund Manifest
  late TextEditingController _creationReasonController;
  late List<TextEditingController> _goalControllers;
  late List<TextEditingController> _resolutionControllers;

  // Available fund icons
  static const List<String> _fundIcons = [
    '💰', '🏦', '💎', '🎓', '🏥', '🏠', '🚗', '✈️',
    '🎁', '🎉', '🌟', '🏆', '📚', '🎨', '🎵', '⚽',
  ];

  @override
  void initState() {
    super.initState();
    _initializeFromFund();
  }

  void _initializeFromFund() {
    final fund = widget.fundToEdit;

    // Basic Info
    _nameArController = TextEditingController(text: fund.details.name.ar);
    _nameEnController = TextEditingController(text: fund.details.name.en);
    _descriptionController = TextEditingController(text: fund.details.description);
    _monthlyFeeController = TextEditingController(
      text: fund.rules.monthlyFee.toStringAsFixed(2),
    );
    _selectedIcon = '💰'; // Icon picker not editable in this version

    // Fund Config
    _canLend = fund.config.canLend;
    _hasMandatoryFee = fund.config.hasMandatoryFee;
    _allowDonations = fund.config.allowDonations;
    _requiresGuarantor = fund.config.requiresGuarantor;
    _distributesProfits = fund.config.distributesProfits;
    _loanEligibilityMonthsController = TextEditingController(
      text: fund.config.loanEligibilityMonths?.toString() ?? '3',
    );

    // Fund Manifest
    _creationReasonController = TextEditingController(
      text: fund.manifest?.creationReason ?? '',
    );
    _goalControllers = (fund.manifest?.goals ?? [])
        .map((goal) => TextEditingController(text: goal))
        .toList();
    if (_goalControllers.isEmpty) {
      _goalControllers.add(TextEditingController());
    }
    _resolutionControllers = (fund.manifest?.resolutions ?? [])
        .map((resolution) => TextEditingController(text: resolution))
        .toList();
    if (_resolutionControllers.isEmpty) {
      _resolutionControllers.add(TextEditingController());
    }
  }

  @override
  void dispose() {
    _nameArController.dispose();
    _nameEnController.dispose();
    _descriptionController.dispose();
    _monthlyFeeController.dispose();
    _loanEligibilityMonthsController.dispose();
    _creationReasonController.dispose();
    for (var controller in _goalControllers) {
      controller.dispose();
    }
    for (var controller in _resolutionControllers) {
      controller.dispose();
    }
    _scrollController.dispose();
    super.dispose();
  }

  void _addGoal() {
    setState(() {
      _goalControllers.add(TextEditingController());
    });
  }

  void _removeGoal(int index) {
    if (_goalControllers.length > 1) {
      setState(() {
        _goalControllers[index].dispose();
        _goalControllers.removeAt(index);
      });
    }
  }

  void _addResolution() {
    setState(() {
      _resolutionControllers.add(TextEditingController());
    });
  }

  void _removeResolution(int index) {
    if (_resolutionControllers.length > 1) {
      setState(() {
        _resolutionControllers[index].dispose();
        _resolutionControllers.removeAt(index);
      });
    }
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    // Validate at least one goal
    final goals = _goalControllers
        .map((c) => c.text.trim())
        .where((text) => text.isNotEmpty)
        .toList();

    if (goals.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.fund_at_least_one_goal),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final fundNotifier = ref.read(fundNotifierProvider.notifier);

    final updatedFund = FundModel(
      fundId: widget.fundToEdit.fundId,
      details: FundDetailsModel(
        name: MultilingualNameModel(
          ar: _nameArController.text.trim(),
          en: _nameEnController.text.trim(),
        ),
        description: _descriptionController.text.trim(),
      ),
      config: FundConfig(
        canLend: _canLend,
        hasMandatoryFee: _hasMandatoryFee,
        allowDonations: _allowDonations,
        requiresGuarantor: _requiresGuarantor,
        distributesProfits: _distributesProfits,
        loanEligibilityMonths: _canLend
            ? int.tryParse(_loanEligibilityMonthsController.text)
            : null,
      ),
      rules: FundRulesModel(
        monthlyFee: double.tryParse(_monthlyFeeController.text) ?? 0.0,
        penaltyMonthsLimit: widget.fundToEdit.rules.penaltyMonthsLimit,
      ),
      financials: widget.fundToEdit.financials,
      manifest: FundManifest(
        creationReason: _creationReasonController.text.trim(),
        goals: goals,
        resolutions: _resolutionControllers
            .map((c) => c.text.trim())
            .where((text) => text.isNotEmpty)
            .toList(),
      ),
    );

    final success = await fundNotifier.updateFund(updatedFund);

    if (success && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.fund_updated_successfully),
          backgroundColor: Colors.green,
        ),
      );
      Navigator.of(context).pop(true);
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.fund_update_failed),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.fund_edit_title),
        backgroundColor: AppTheme.oliveGreen,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppTheme.oliveGreen.withOpacity(0.1),
              Colors.white,
            ],
          ),
        ),
        child: Form(
          key: _formKey,
          child: Stepper(
            currentStep: _currentStep,
            controller: _scrollController,
            onStepContinue: () {
              if (_currentStep < 2) {
                setState(() {
                  _currentStep++;
                });
              } else {
                _submitForm();
              }
            },
            onStepCancel: () {
              if (_currentStep > 0) {
                setState(() {
                  _currentStep--;
                });
              } else {
                Navigator.of(context).pop();
              }
            },
            onStepTapped: (step) {
              setState(() {
                _currentStep = step;
              });
            },
            steps: [
              // Step 1: Basic Information
              Step(
                title: Text(l10n.fund_basic_info),
                content: _buildBasicInfoStep(l10n, theme),
                isActive: _currentStep == 0,
              ),
              // Step 2: Fund Configuration
              Step(
                title: Text(l10n.fund_configuration),
                content: _buildConfigStep(l10n, theme),
                isActive: _currentStep == 1,
              ),
              // Step 3: Fund Manifest
              Step(
                title: Text(l10n.fund_manifest),
                content: _buildManifestStep(l10n, theme),
                isActive: _currentStep == 2,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBasicInfoStep(AppLocalizations l10n, ThemeData theme) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Fund Icon (Read-only display)
          Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: AppTheme.oliveGreen.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Row(
              children: [
                Text(
                  '💰',
                  style: TextStyle(fontSize: 32.sp),
                ),
                SizedBox(width: 12.w),
                Text(
                  l10n.fund_icon_readonly,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: Colors.grey.shade700,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 24.h),

          // Fund Name (Arabic)
          TextFormField(
            controller: _nameArController,
            decoration: InputDecoration(
              labelText: '${l10n.fund_name} (${l10n.arabic})',
              hintText: l10n.fund_name_ar_hint,
              prefixIcon: const Icon(Icons.translate, color: AppTheme.oliveGreen),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
              filled: true,
              fillColor: Colors.white,
            ),
            textDirection: TextDirection.rtl,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return l10n.validation_required;
              }
              return null;
            },
          ),
          SizedBox(height: 16.h),

          // Fund Name (English)
          TextFormField(
            controller: _nameEnController,
            decoration: InputDecoration(
              labelText: '${l10n.fund_name} (${l10n.english})',
              hintText: l10n.fund_name_en_hint,
              prefixIcon: const Icon(Icons.translate, color: AppTheme.oliveGreen),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
              filled: true,
              fillColor: Colors.white,
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return l10n.validation_required;
              }
              return null;
            },
          ),
          SizedBox(height: 16.h),

          // Description
          TextFormField(
            controller: _descriptionController,
            maxLines: 3,
            decoration: InputDecoration(
              labelText: l10n.fund_description,
              hintText: l10n.fund_description_hint,
              prefixIcon: const Icon(Icons.description, color: AppTheme.oliveGreen),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
              filled: true,
              fillColor: Colors.white,
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return l10n.validation_required;
              }
              return null;
            },
          ),
          SizedBox(height: 16.h),

          // Monthly Fee
          TextFormField(
            controller: _monthlyFeeController,
            keyboardType: TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              labelText: l10n.fund_monthly_fee,
              hintText: '0.00',
              prefixIcon: const Icon(Icons.calendar_month, color: AppTheme.oliveGreen),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
              filled: true,
              fillColor: Colors.white,
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return l10n.validation_required;
              }
              if (double.tryParse(value) == null) {
                return l10n.validation_invalid_number;
              }
              return null;
            },
          ),
        ],
      ),
    );
  }

  Widget _buildConfigStep(AppLocalizations l10n, ThemeData theme) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Header
          Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [AppTheme.oliveGreen, AppTheme.oliveGreen.withOpacity(0.8)],
              ),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Row(
              children: [
                Icon(Icons.settings_suggest, color: AppTheme.gold, size: 24.sp),
                SizedBox(width: 12.w),
                Text(
                  l10n.fund_config_brain,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 24.h),

          // Can Lend Toggle
          _buildConfigToggle(
            l10n.fund_can_lend,
            l10n.fund_can_lend_description,
            _canLend,
            (value) {
              setState(() {
                _canLend = value;
              });
            },
            Icons.account_balance,
          ),
          SizedBox(height: 12.h),

          // Loan Eligibility Months (conditional)
          AnimatedSize(
            duration: const Duration(milliseconds: 300),
            child: _canLend
                ? Padding(
                    padding: EdgeInsets.only(left: 16.w, bottom: 12.h),
                    child: TextFormField(
                      controller: _loanEligibilityMonthsController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: l10n.fund_loan_eligibility_months,
                        hintText: '3',
                        prefixIcon: const Icon(Icons.schedule, color: AppTheme.gold),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        filled: true,
                        fillColor: Colors.white,
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return l10n.validation_required;
                        }
                        final months = int.tryParse(value);
                        if (months == null || months < 1) {
                          return l10n.validation_invalid_number;
                        }
                        return null;
                      },
                    ),
                  )
                : const SizedBox.shrink(),
          ),

          // Has Mandatory Fee Toggle
          _buildConfigToggle(
            l10n.fund_has_mandatory_fee,
            l10n.fund_has_mandatory_fee_description,
            _hasMandatoryFee,
            (value) {
              setState(() {
                _hasMandatoryFee = value;
              });
            },
            Icons.receipt_long,
          ),
          SizedBox(height: 12.h),

          // Allow Donations Toggle
          _buildConfigToggle(
            l10n.fund_allow_donations,
            l10n.fund_allow_donations_description,
            _allowDonations,
            (value) {
              setState(() {
                _allowDonations = value;
              });
            },
            Icons.volunteer_activism,
          ),
          SizedBox(height: 12.h),

          // Requires Guarantor Toggle
          _buildConfigToggle(
            l10n.fund_requires_guarantor,
            l10n.fund_requires_guarantor_description,
            _requiresGuarantor,
            (value) {
              setState(() {
                _requiresGuarantor = value;
              });
            },
            Icons.handshake,
          ),
          SizedBox(height: 12.h),

          // Distributes Profits Toggle
          _buildConfigToggle(
            l10n.fund_distributes_profits,
            l10n.fund_distributes_profits_description,
            _distributesProfits,
            (value) {
              setState(() {
                _distributesProfits = value;
              });
            },
            Icons.trending_up,
          ),
        ],
      ),
    );
  }

  Widget _buildConfigToggle(
    String title,
    String description,
    bool value,
    Function(bool) onChanged,
    IconData icon,
  ) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: value ? AppTheme.gold : Colors.grey.shade300,
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 48.w,
            height: 48.h,
            decoration: BoxDecoration(
              color: value ? AppTheme.gold.withOpacity(0.2) : Colors.grey.shade100,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(
              icon,
              color: value ? AppTheme.gold : Colors.grey.shade600,
              size: 24.sp,
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                    color: value ? AppTheme.oliveGreen : Colors.grey.shade800,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: Colors.grey.shade600,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: AppTheme.gold,
          ),
        ],
      ),
    );
  }

  Widget _buildManifestStep(AppLocalizations l10n, ThemeData theme) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Header
          Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [AppTheme.oliveGreen, AppTheme.oliveGreen.withOpacity(0.8)],
              ),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Row(
              children: [
                Icon(Icons.description, color: AppTheme.gold, size: 24.sp),
                SizedBox(width: 12.w),
                Text(
                  l10n.fund_manifest_soul,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 24.h),

          // Creation Reason
          TextFormField(
            controller: _creationReasonController,
            maxLines: 3,
            decoration: InputDecoration(
              labelText: l10n.fund_creation_reason,
              hintText: l10n.fund_creation_reason_hint,
              prefixIcon: const Icon(Icons.lightbulb_outline, color: AppTheme.oliveGreen),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
              filled: true,
              fillColor: Colors.white,
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return l10n.validation_required;
              }
              return null;
            },
          ),
          SizedBox(height: 24.h),

          // Goals Section
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.fund_goals,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppTheme.oliveGreen,
                ),
              ),
              TextButton.icon(
                onPressed: _addGoal,
                icon: const Icon(Icons.add, color: AppTheme.gold),
                label: Text(
                  l10n.fund_add_goal,
                  style: const TextStyle(color: AppTheme.gold),
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          ..._goalControllers.asMap().entries.map((entry) {
            final index = entry.key;
            final controller = entry.value;
            return Padding(
              padding: EdgeInsets.only(bottom: 12.h),
              child: Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: controller,
                      decoration: InputDecoration(
                        hintText: '${l10n.fund_goal} ${index + 1}',
                        prefixIcon: const Icon(Icons.flag, color: AppTheme.oliveGreen),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        filled: true,
                        fillColor: Colors.white,
                      ),
                    ),
                  ),
                  if (_goalControllers.length > 1)
                    IconButton(
                      onPressed: () => _removeGoal(index),
                      icon: const Icon(Icons.remove_circle, color: Colors.red),
                    ),
                ],
              ),
            );
          }),
          SizedBox(height: 24.h),

          // Resolutions Section
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.fund_resolutions,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppTheme.oliveGreen,
                ),
              ),
              TextButton.icon(
                onPressed: _addResolution,
                icon: const Icon(Icons.add, color: AppTheme.gold),
                label: Text(
                  l10n.fund_add_resolution,
                  style: const TextStyle(color: AppTheme.gold),
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          ..._resolutionControllers.asMap().entries.map((entry) {
            final index = entry.key;
            final controller = entry.value;
            return Padding(
              padding: EdgeInsets.only(bottom: 12.h),
              child: Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: controller,
                      decoration: InputDecoration(
                        hintText: '${l10n.fund_resolution} ${index + 1}',
                        prefixIcon: const Icon(Icons.gavel, color: AppTheme.oliveGreen),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        filled: true,
                        fillColor: Colors.white,
                      ),
                    ),
                  ),
                  if (_resolutionControllers.length > 1)
                    IconButton(
                      onPressed: () => _removeResolution(index),
                      icon: const Icon(Icons.remove_circle, color: Colors.red),
                    ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}
