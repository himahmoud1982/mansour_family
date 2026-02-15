import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:mansour_family/features/funds/data/models/fund_model.dart';
import 'package:mansour_family/features/funds/data/models/wallet_model.dart';
import 'package:mansour_family/features/user/data/models/multilingual_name_model.dart';
import 'package:mansour_family/features/funds/presentation/providers/fund_provider.dart';
import 'package:mansour_family/core/theme/app_theme.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

/// Create Fund Screen - Admin Only
/// 
/// Allows admins to create "Smart Funds" with specific rules and documentation.
/// Uses modular FundConfig for flexible feature toggling and FundManifest for documentation.
class CreateFundScreen extends ConsumerStatefulWidget {
  const CreateFundScreen({super.key});

  @override
  ConsumerState<CreateFundScreen> createState() => _CreateFundScreenState();
}

class _CreateFundScreenState extends ConsumerState<CreateFundScreen> {
  final _formKey = GlobalKey<FormState>();
  final _scrollController = ScrollController();
  int _currentStep = 0;

  // Basic Info
  final _nameArController = TextEditingController();
  final _nameEnController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _initialBalanceController = TextEditingController(text: '0.0');
  final _monthlyFeeController = TextEditingController(text: '0.0');
  String _selectedIcon = '💰';

  // Fund Config
  bool _canLend = false;
  bool _hasMandatoryFee = false;
  bool _allowDonations = true;
  bool _requiresGuarantor = false;
  bool _distributesProfits = false;
  final _loanEligibilityMonthsController = TextEditingController(text: '3');

  // Fund Manifest
  final _creationReasonController = TextEditingController();
  final List<TextEditingController> _goalControllers = [TextEditingController()];
  final List<TextEditingController> _resolutionControllers = [TextEditingController()];

  // Available fund icons
  static const List<String> _fundIcons = [
    '💰', '🏦', '💎', '🎓', '🏥', '🏠', '🚗', '✈️',
    '🎁', '🎉', '🌟', '🏆', '📚', '🎨', '🎵', '⚽',
  ];

  @override
  void dispose() {
    _nameArController.dispose();
    _nameEnController.dispose();
    _descriptionController.dispose();
    _initialBalanceController.dispose();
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

    final fund = FundModel(
      fundId: const Uuid().v4(),
      details: FundDetailsModel(
        name: MultilingualNameModel(
          ar: _nameArController.text.trim(),
          en: _nameEnController.text.trim(),
        ),
        description: _descriptionController.text.trim(),
        icon: _selectedIcon,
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
        penaltyMonthsLimit: 3,
      ),
      financials: FundFinancialsModel(
        totalBalance: double.tryParse(_initialBalanceController.text) ?? 0.0,
        totalDebt: 0.0,
      ),
      manifest: FundManifest(
        creationReason: _creationReasonController.text.trim(),
        goals: goals,
        resolutions: _resolutionControllers
            .map((c) => c.text.trim())
            .where((text) => text.isNotEmpty)
            .toList(),
      ),
    );

    final success = await fundNotifier.createFund(fund);

    if (success && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.fund_created_successfully),
          backgroundColor: Colors.green,
        ),
      );
      Navigator.of(context).pop(true);
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.fund_creation_failed),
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
        title: Text(l10n.create_fund),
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
              // Step 2: Fund Configuration (The Brain)
              Step(
                title: Text(l10n.fund_configuration),
                content: _buildConfigStep(l10n, theme),
                isActive: _currentStep == 1,
              ),
              // Step 3: Fund Manifest (The Soul)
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
          // Icon Picker
          Text(
            l10n.fund_icon,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: AppTheme.oliveGreen,
            ),
          ),
          SizedBox(height: 12.h),
          Container(
            height: 80.h,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _fundIcons.length,
              itemBuilder: (context, index) {
                final icon = _fundIcons[index];
                final isSelected = _selectedIcon == icon;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedIcon = icon;
                    });
                  },
                  child: Container(
                    width: 60.w,
                    margin: EdgeInsets.symmetric(horizontal: 4.w),
                    decoration: BoxDecoration(
                      color: isSelected ? AppTheme.gold : Colors.white,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                        color: isSelected ? AppTheme.gold : Colors.grey.shade300,
                        width: 2,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        icon,
                        style: TextStyle(fontSize: 32.sp),
                      ),
                    ),
                  ),
                );
              },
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

          // Initial Balance
          TextFormField(
            controller: _initialBalanceController,
            keyboardType: TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              labelText: l10n.fund_initial_balance,
              hintText: '0.00',
              prefixIcon: const Icon(Icons.account_balance_wallet, color: AppTheme.oliveGreen),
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
                        if (_canLend && (value == null || value.trim().isEmpty)) {
                          return l10n.validation_required;
                        }
                        final months = int.tryParse(value ?? '');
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
    ValueChanged<bool> onChanged,
    IconData icon,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: SwitchListTile(
        value: value,
        onChanged: onChanged,
        title: Row(
          children: [
            Container(
              padding: EdgeInsets.all(8.w),
              decoration: BoxDecoration(
                color: value ? AppTheme.gold.withOpacity(0.2) : Colors.grey.shade100,
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Icon(
                icon,
                color: value ? AppTheme.gold : Colors.grey.shade600,
                size: 20.sp,
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14.sp,
                  color: value ? AppTheme.oliveGreen : Colors.grey.shade800,
                ),
              ),
            ),
          ],
        ),
        subtitle: Text(
          description,
          style: TextStyle(
            fontSize: 12.sp,
            color: Colors.grey.shade600,
          ),
        ),
        activeColor: AppTheme.gold,
        activeTrackColor: AppTheme.gold.withOpacity(0.3),
        contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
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
                Icon(Icons.article, color: AppTheme.gold, size: 24.sp),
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
          Text(
            l10n.fund_creation_reason,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: AppTheme.oliveGreen,
            ),
          ),
          SizedBox(height: 8.h),
          TextFormField(
            controller: _creationReasonController,
            maxLines: 4,
            decoration: InputDecoration(
              hintText: l10n.fund_creation_reason_hint,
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
                  l10n.add,
                  style: const TextStyle(color: AppTheme.gold),
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          ...List.generate(_goalControllers.length, (index) {
            return Padding(
              padding: EdgeInsets.only(bottom: 12.h),
              child: Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _goalControllers[index],
                      decoration: InputDecoration(
                        hintText: '${l10n.fund_goal} ${index + 1}',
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
                  l10n.add,
                  style: const TextStyle(color: AppTheme.gold),
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          ...List.generate(_resolutionControllers.length, (index) {
            return Padding(
              padding: EdgeInsets.only(bottom: 12.h),
              child: Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _resolutionControllers[index],
                      decoration: InputDecoration(
                        hintText: '${l10n.fund_resolution} ${index + 1}',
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
