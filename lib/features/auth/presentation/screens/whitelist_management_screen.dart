import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:mansour_family/core/theme/app_colors.dart';
import 'package:mansour_family/features/auth/presentation/providers/auth_provider.dart';

/// Whitelist Management Screen for Super Admin
/// Allows adding and removing phone numbers from the whitelist
class WhitelistManagementScreen extends ConsumerStatefulWidget {
  const WhitelistManagementScreen({super.key});

  @override
  ConsumerState<WhitelistManagementScreen> createState() =>
      _WhitelistManagementScreenState();
}

class _WhitelistManagementScreenState
    extends ConsumerState<WhitelistManagementScreen> {
  final _phoneController = TextEditingController();
  final _nameController = TextEditingController();
  bool _isLoading = false;
  List<Map<String, dynamic>> _whitelist = [];

  @override
  void initState() {
    super.initState();
    _loadWhitelist();
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  /// Validates Jordanian phone number format (079/077/078 + 7 digits = 10 digits total)
  bool _isValidJordanianPhone(String phone) {
    final regex = RegExp(r'^(079|077|078)\d{7}$');
    return regex.hasMatch(phone);
  }

  /// Load the whitelist from Firestore
  Future<void> _loadWhitelist() async {
    setState(() => _isLoading = true);

    final authNotifier = ref.read(authNotifierProvider.notifier);
    final result = await authNotifier.getWhitelist();

    result.fold(
      (failure) {
        setState(() => _isLoading = false);
        _showError(failure.message);
      },
      (whitelist) {
        setState(() {
          _whitelist = whitelist;
          _isLoading = false;
        });
      },
    );
  }

  /// Add a phone number to the whitelist
  Future<void> _addToWhitelist() async {
    final phone = _phoneController.text.trim();
    final name = _nameController.text.trim();

    if (phone.isEmpty) {
      _showError('auth.phone_required'.tr());
      return;
    }

    if (!_isValidJordanianPhone(phone)) {
      _showError('auth.phone_format_jordan'.tr());
      return;
    }

    setState(() => _isLoading = true);

    final authNotifier = ref.read(authNotifierProvider.notifier);
    final result = await authNotifier.addToWhitelist(
      phoneNumber: phone,
      name: name.isEmpty ? null : name,
    );

    setState(() => _isLoading = false);

    result.fold(
      (failure) {
        _showError(failure.message);
      },
      (_) {
        _showSuccess('auth.added_to_whitelist'.tr());
        _phoneController.clear();
        _nameController.clear();
        _loadWhitelist();
      },
    );
  }

  /// Remove a phone number from the whitelist
  Future<void> _removeFromWhitelist(String phone) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('auth.confirm_remove_title'.tr()),
        content: Text('auth.confirm_remove_message'.tr().replaceAll('{0}', phone)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text('auth.cancel'.tr()),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text('auth.remove'.tr()),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    setState(() => _isLoading = true);

    final authNotifier = ref.read(authNotifierProvider.notifier);
    final result = await authNotifier.removeFromWhitelist(phone);

    setState(() => _isLoading = false);

    result.fold(
      (failure) {
        _showError(failure.message);
      },
      (_) {
        _showSuccess('auth.removed_from_whitelist'.tr());
        _loadWhitelist();
      },
    );
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.error_outline, color: AppColors.white),
            const SizedBox(width: 12),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: AppColors.error,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        margin: const EdgeInsets.all(16),
      ),
    );
  }

  void _showSuccess(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle_outline, color: AppColors.white),
            const SizedBox(width: 12),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: AppColors.success,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        margin: const EdgeInsets.all(16),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('auth.whitelist_management'.tr()),
        backgroundColor: AppColors.primaryOlive,
        foregroundColor: AppColors.white,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.backgroundLight, AppColors.primaryOliveLighter],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Add to Whitelist Card
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primaryOlive.withOpacity(0.1),
                        blurRadius: 20,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'auth.add_to_whitelist'.tr(),
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: AppColors.primaryOlive,
                            ),
                      ),
                      const SizedBox(height: 16),
                      // Phone Number Field
                      TextField(
                        controller: _phoneController,
                        keyboardType: TextInputType.number,
                        textInputAction: TextInputAction.next,
                        decoration: InputDecoration(
                          labelText: 'auth.phone_number'.tr(),
                          hintText: 'auth.phone_hint_jordan'.tr(),
                          prefixIcon: const Icon(Icons.phone_outlined),
                          filled: true,
                          fillColor: AppColors.greyLight.withOpacity(0.3),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide.none,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide.none,
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: const BorderSide(
                              color: AppColors.primaryOlive,
                              width: 2,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      // Name Field (Optional)
                      TextField(
                        controller: _nameController,
                        keyboardType: TextInputType.name,
                        textInputAction: TextInputAction.done,
                        onSubmitted: (_) => _addToWhitelist(),
                        decoration: InputDecoration(
                          labelText: 'auth.name'.tr() + ' (${'auth.optional'.tr()})',
                          hintText: 'auth.name_hint'.tr(),
                          prefixIcon: const Icon(Icons.person_outline),
                          filled: true,
                          fillColor: AppColors.greyLight.withOpacity(0.3),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide.none,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide.none,
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: const BorderSide(
                              color: AppColors.primaryOlive,
                              width: 2,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      // Add Button
                      ElevatedButton(
                        onPressed: _isLoading ? null : _addToWhitelist,
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          elevation: 0,
                          backgroundColor: AppColors.primaryOlive,
                          foregroundColor: AppColors.white,
                        ),
                        child: _isLoading
                            ? const SizedBox(
                                height: 24,
                                width: 24,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.5,
                                  color: AppColors.white,
                                ),
                              )
                            : Text(
                                'auth.add_to_whitelist'.tr(),
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 0.5,
                                ),
                              ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Whitelist List Card
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primaryOlive.withOpacity(0.1),
                        blurRadius: 20,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'auth.whitelisted_numbers'.tr(),
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.primaryOlive,
                                ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.refresh),
                            onPressed: _isLoading ? null : _loadWhitelist,
                            tooltip: 'Refresh',
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      if (_isLoading && _whitelist.isEmpty)
                        const Center(
                          child: Padding(
                            padding: EdgeInsets.all(32.0),
                            child: CircularProgressIndicator(),
                          ),
                        )
                      else if (_whitelist.isEmpty)
                        Center(
                          child: Padding(
                            padding: const EdgeInsets.all(32.0),
                            child: Column(
                              children: [
                                Icon(
                                  Icons.phone_disabled,
                                  size: 64,
                                  color: AppColors.grey,
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  'auth.no_whitelisted_numbers'.tr(),
                                  style: TextStyle(
                                    color: AppColors.grey,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                      else
                        ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: _whitelist.length,
                          separatorBuilder: (context, index) => const Divider(
                            height: 1,
                            color: AppColors.greyLight,
                          ),
                          itemBuilder: (context, index) {
                            final item = _whitelist[index];
                            final phone = item['phone'] as String;
                            final name = item['name'] as String;
                            final isSuperAdmin = item['isSuperAdmin'] as bool;

                            return ListTile(
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              leading: CircleAvatar(
                                backgroundColor: isSuperAdmin
                                    ? AppColors.secondaryGold
                                    : AppColors.primaryOlive,
                                child: Icon(
                                  isSuperAdmin ? Icons.star : Icons.person,
                                  color: AppColors.white,
                                ),
                              ),
                              title: Text(
                                name.isEmpty ? phone : name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              subtitle: Text(phone),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  if (isSuperAdmin)
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: AppColors.secondaryGold
                                            .withOpacity(0.2),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Text(
                                        'auth.super_admin'.tr(),
                                        style: TextStyle(
                                          color: AppColors.secondaryGold,
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  if (!isSuperAdmin)
                                    IconButton(
                                      icon: const Icon(Icons.delete_outline),
                                      color: AppColors.error,
                                      onPressed: () => _removeFromWhitelist(phone),
                                    ),
                                ],
                              ),
                            );
                          },
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
