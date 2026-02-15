import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mansour_family/features/transactions/data/models/transaction_model.dart';
import 'package:mansour_family/features/transactions/domain/usecases/process_transaction_usecase.dart';
import 'package:mansour_family/features/transactions/presentation/providers/transaction_provider.dart';
import 'package:mansour_family/features/auth/presentation/providers/auth_provider.dart';

/// PaymentScreen
///
/// Form screen for processing payments (Monthly Fee, Deposit, Donation).
/// 
/// Structure:
/// - Scaffold with AppBar
/// - Form with:
///   - DropdownButton: Select Transaction Type
///   - TextFormField: Amount (Numeric only)
///   - ImagePickerWidget: Placeholder for proof image
///   - ElevatedButton: Submit Payment
/// 
/// Integration:
/// - Uses ConsumerWidget (Riverpod)
/// - Calls ref.read(transactionProvider.notifier).processTransaction(...)
/// - Shows loading state during submission
/// - Shows SnackBar on success, Error Dialog on failure
class PaymentScreen extends ConsumerStatefulWidget {
  const PaymentScreen({super.key});

  @override
  ConsumerState<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends ConsumerState<PaymentScreen> {
  // Form key for validation
  final _formKey = GlobalKey<FormState>();

  // Form fields
  TransactionType _selectedType = TransactionType.deposit;
  final _amountController = TextEditingController();
  final _descriptionController = TextEditingController();
  String? _selectedProofImage;

  // Loading state
  bool _isSubmitting = false;

  @override
  void dispose() {
    _amountController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  /// Map transaction type to display name
  String _getTransactionTypeName(TransactionType type) {
    switch (type) {
      case TransactionType.deposit:
        return 'Deposit';
      case TransactionType.monthlyFeeDeduction:
        return 'Monthly Fee';
      case TransactionType.sharedExpenseSplit:
        return 'Shared Expense';
      case TransactionType.payout:
        return 'Payout';
      case TransactionType.loanRequest:
        return 'Loan Request';
      case TransactionType.loanRepayment:
        return 'Loan Repayment';
    }
  }

  /// Handle proof image selection (placeholder)
  void _handleProofImageSelection() {
    // TODO: Implement actual image picker when image_picker package is configured
    // For now, just show a dialog simulating selection
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Select Proof Image'),
        content: const Text('Image picker will be configured in future updates.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  /// Handle form submission
  Future<void> _handleSubmit() async {
    // Validate form
    if (!_formKey.currentState!.validate()) {
      return;
    }

    // Get current user ID
    final currentUser = ref.read(currentUserProvider);
    if (currentUser == null) {
      _showErrorDialog('You must be logged in to make a payment.');
      return;
    }

    // Parse amount
    final amount = double.tryParse(_amountController.text);
    if (amount == null || amount <= 0) {
      _showErrorDialog('Please enter a valid amount greater than zero.');
      return;
    }

    setState(() {
      _isSubmitting = true;
    });

    try {
      // Process transaction
      final transactionId = await ref.read(transactionNotifierProvider.notifier).processTransaction(
        TransactionParams(
          amount: amount,
          type: _selectedType,
          userId: currentUser.uid,
          description: _descriptionController.text.trim().isEmpty
              ? null
              : _descriptionController.text.trim(),
          proofImage: _selectedProofImage,
        ),
      );

      if (mounted) {
        if (transactionId != null) {
          // Success: Show SnackBar and navigate back
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Payment submitted successfully!'),
              backgroundColor: Colors.green,
              duration: Duration(seconds: 2),
            ),
          );
          Navigator.pop(context);
        } else {
          // Failure: Show error dialog
          _showErrorDialog('Failed to submit payment. Please try again.');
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

    return Scaffold(
      appBar: AppBar(
        title: const Text('Make Payment'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Transaction Type Dropdown
              Text(
                'Transaction Type',
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<TransactionType>(
                value: _selectedType,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: theme.colorScheme.surface,
                ),
                items: const [
                  DropdownMenuItem(
                    value: TransactionType.deposit,
                    child: Text('Deposit'),
                  ),
                  DropdownMenuItem(
                    value: TransactionType.monthlyFeeDeduction,
                    child: Text('Monthly Fee'),
                  ),
                  DropdownMenuItem(
                    value: TransactionType.sharedExpenseSplit,
                    child: Text('Shared Expense'),
                  ),
                  DropdownMenuItem(
                    value: TransactionType.loanRequest,
                    child: Text('Loan Request'),
                  ),
                  DropdownMenuItem(
                    value: TransactionType.loanRepayment,
                    child: Text('Loan Repayment'),
                  ),
                ],
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      _selectedType = value;
                    });
                  }
                },
              ),
              const SizedBox(height: 24),

              // Amount Field
              Text(
                'Amount',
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
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter an amount';
                  }
                  final amount = double.tryParse(value);
                  if (amount == null || amount <= 0) {
                    return 'Please enter a valid amount greater than zero';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),

              // Description Field (Optional)
              Text(
                'Description (Optional)',
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _descriptionController,
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: 'Add a note or description',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: theme.colorScheme.surface,
                ),
              ),
              const SizedBox(height: 24),

              // Proof Image Picker (Placeholder)
              Text(
                'Proof Image (Optional)',
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              InkWell(
                onTap: _handleProofImageSelection,
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  height: 150,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surface,
                    border: Border.all(
                      color: Colors.grey.shade300,
                      style: BorderStyle.solid,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.cloud_upload_outlined,
                        size: 48,
                        color: Colors.grey.shade400,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Tap to select proof image',
                        style: textTheme.bodyMedium?.copyWith(
                          color: Colors.grey.shade600,
                        ),
                      ),
                      if (_selectedProofImage != null) ...[
                        const SizedBox(height: 8),
                        Icon(
                          Icons.check_circle,
                          color: Colors.green,
                          size: 24,
                        ),
                      ],
                    ],
                  ),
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
                        'Submit Payment',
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
