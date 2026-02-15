import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mansour_family/features/funds/data/models/fund_model.dart';
import 'package:mansour_family/features/funds/presentation/providers/fund_provider.dart';
import 'package:mansour_family/features/transactions/domain/usecases/request_loan_usecase.dart';
import 'package:mansour_family/features/transactions/presentation/providers/transaction_provider.dart';

/// LoanRequestScreen
///
/// Form screen for requesting a loan from a fund.
/// 
/// Structure:
/// - Scaffold with AppBar
/// - Form with:
///   - DropdownButton: Select Fund (only funds that allow loans)
///   - TextFormField: Amount (Numeric only)
///   - TextFormField: Reason (Multiline)
///   - ElevatedButton: Submit Request
/// 
/// Integration:
/// - Uses ConsumerWidget (Riverpod)
/// - Calls ref.read(transactionProvider.notifier).requestLoan(...)
/// - Automatically runs eligibility check via RequestLoanUseCase
/// - Shows loading state during submission
/// - Shows SnackBar on success, Error Dialog on failure with specific reason
class LoanRequestScreen extends ConsumerStatefulWidget {
  const LoanRequestScreen({super.key});

  @override
  ConsumerState<LoanRequestScreen> createState() => _LoanRequestScreenState();
}

class _LoanRequestScreenState extends ConsumerState<LoanRequestScreen> {
  // Form key for validation
  final _formKey = GlobalKey<FormState>();

  // Form fields
  FundModel? _selectedFund;
  final _amountController = TextEditingController();
  final _reasonController = TextEditingController();

  // Loading state
  bool _isSubmitting = false;

  @override
  void dispose() {
    _amountController.dispose();
    _reasonController.dispose();
    super.dispose();
  }

  /// Handle form submission
  Future<void> _handleSubmit() async {
    // Validate form
    if (!_formKey.currentState!.validate()) {
      return;
    }

    // Validate fund selection
    if (_selectedFund == null) {
      _showErrorDialog('Please select a fund.');
      return;
    }

    // Parse amount
    final amount = double.tryParse(_amountController.text);
    if (amount == null || amount <= 0) {
      _showErrorDialog('Please enter a valid amount greater than zero.');
      return;
    }

    // Validate reason
    final reason = _reasonController.text.trim();
    if (reason.isEmpty) {
      _showErrorDialog('Please provide a reason for the loan.');
      return;
    }

    setState(() {
      _isSubmitting = true;
    });

    try {
      // Request loan (this will automatically check eligibility)
      final transactionId = await ref.read(transactionNotifierProvider.notifier).requestLoan(
        RequestLoanParams(
          userId: 'test_user_123', // TODO: Replace with actual auth user ID
          fundId: _selectedFund!.fundId,
          amount: amount,
          reason: reason,
        ),
      );

      if (mounted) {
        if (transactionId != null) {
          // Success: Show SnackBar and navigate back
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Loan request submitted successfully!'),
              backgroundColor: Colors.green,
              duration: Duration(seconds: 2),
            ),
          );
          Navigator.pop(context);
        } else {
          // Failure: Show error dialog with specific reason
          // The error message will contain the eligibility failure reason
          final errorState = ref.read(transactionNotifierProvider);
          if (errorState is AsyncError) {
            _showErrorDialog(errorState.error.toString());
          } else {
            _showErrorDialog('Failed to submit loan request. Please try again.');
          }
        }
      }
    } catch (e) {
      if (mounted) {
        _showErrorDialog('An error occurred: ${e.toString()}');
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  /// Show error dialog
  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Error'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

    // Watch loan funds
    final loanFundsAsync = ref.watch(allFundsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Request Loan'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Fund Selection Dropdown
              Text(
                'Select Fund',
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              loanFundsAsync.when(
                data: (funds) {
                  // Filter funds that allow loans
                  final loanFunds = funds.where((fund) => fund.config.canLend).toList();

                  if (loanFunds.isEmpty) {
                    return Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.orange.shade50,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.orange.shade300),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.info_outline,
                            color: Colors.orange.shade700,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'No funds available for loans at this time.',
                              style: TextStyle(
                                color: Colors.orange.shade700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  return DropdownButtonFormField<FundModel>(
                    initialValue: _selectedFund,
                    decoration: InputDecoration(
                      labelText: 'Choose a fund',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      filled: true,
                      fillColor: theme.colorScheme.surface,
                    ),
                    items: loanFunds.map((fund) {
                      return DropdownMenuItem<FundModel>(
                        value: fund,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              fund.details.name.en,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              'Available: ${fund.financials.totalBalance.toStringAsFixed(2)}',
                              style: textTheme.bodySmall?.copyWith(
                                color: Colors.grey.shade600,
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        _selectedFund = value;
                      });
                    },
                    validator: (value) {
                      if (value == null) {
                        return 'Please select a fund';
                      }
                      return null;
                    },
                  );
                },
                loading: () => const Center(
                  child: Padding(
                    padding: EdgeInsets.all(32),
                    child: CircularProgressIndicator(),
                  ),
                ),
                error: (error, _) => Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.red.shade50,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.red.shade300),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.error_outline,
                        color: Colors.red.shade700,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Failed to load funds. Please try again.',
                          style: TextStyle(
                            color: Colors.red.shade700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Amount Field
              Text(
                'Loan Amount',
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _amountController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  labelText: 'Enter amount',
                  prefixIcon: const Icon(Icons.attach_money),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: theme.colorScheme.surface,
                  helperText: _selectedFund != null
                      ? 'Available: ${_selectedFund!.financials.totalBalance.toStringAsFixed(2)}'
                      : null,
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter an amount';
                  }
                  final amount = double.tryParse(value);
                  if (amount == null || amount <= 0) {
                    return 'Please enter a valid amount greater than zero';
                  }
                  // Check if amount exceeds available balance
                  if (_selectedFund != null && amount > _selectedFund!.financials.totalBalance) {
                    return 'Amount exceeds available fund balance';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),

              // Reason Field
              Text(
                'Reason for Loan',
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _reasonController,
                maxLines: 5,
                decoration: InputDecoration(
                  labelText: 'Explain why you need this loan',
                  hintText: 'Provide details about how you plan to use the loan...',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: theme.colorScheme.surface,
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please provide a reason for the loan';
                  }
                  if (value.trim().length < 10) {
                    return 'Please provide more details (at least 10 characters)';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),

              // Eligibility Info Card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.blue.shade300),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.info_outline,
                          color: Colors.blue.shade700,
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Loan Eligibility',
                          style: textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Colors.blue.shade700,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'To be eligible for a loan, you must have paid for at least 3 months. Your request will be reviewed by an admin.',
                      style: textTheme.bodySmall?.copyWith(
                        color: Colors.blue.shade700,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              // Submit Button
              ElevatedButton(
                onPressed: _isSubmitting ? null : _handleSubmit,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: _isSubmitting
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Text(
                        'Submit Loan Request',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
