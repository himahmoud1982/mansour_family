import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:mansour_family/core/error/failures.dart';
import 'package:mansour_family/core/theme/app_colors.dart';
import 'package:mansour_family/features/auth/domain/entities/user.dart';
import 'package:mansour_family/features/auth/presentation/providers/auth_provider.dart';
import 'package:mansour_family/features/auth/presentation/screens/forgot_password_screen.dart';
import 'package:mansour_family/features/auth/presentation/screens/register_screen.dart';
import 'package:mansour_family/features/user/presentation/screens/home_screen.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen>
    with SingleTickerProviderStateMixin {
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _isLoading = false;
  bool _isUserKnown = false; // Smart Auth: true if user exists, false otherwise
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  /// Validates Jordanian phone number format (07 + 8 digits = 10 digits total)
  /// Accepts only Jordanian mobile prefixes (079, 077, 078)
  bool _isValidJordanianPhone(String phone) {
    final regex = RegExp(r'^07[789]\d{7}$');
    return regex.hasMatch(phone);
  }

  /// Smart Auth Flow: Phase 1 - Check if user exists
  /// Phase 2 - Login if user exists
  Future<void> _handleContinueOrLogin() async {
    final phone = _phoneController.text.trim();
    
    // Validate phone format first
    if (phone.isEmpty) {
      _showError('auth.phone_required'.tr());
      return;
    }
    
    if (!_isValidJordanianPhone(phone)) {
      _showError('auth.phone_format_jordan'.tr());
      return;
    }

    if (!_isUserKnown) {
      // PHASE 1: CHECK USER EXISTS
      setState(() => _isLoading = true);
      
      final authNotifier = ref.read(authNotifierProvider.notifier);
      final exists = await authNotifier.isUserRegistered(phone);
      
      setState(() => _isLoading = false);
      
      if (exists) {
        // User exists - reveal password field for login
        setState(() => _isUserKnown = true);
      } else {
        // New user - navigate to Register with phone pre-filled
        if (mounted) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => RegisterScreen(initialPhone: phone),
            ),
          );
        }
      }
    } else {
      // PHASE 2: LOGIN (user exists)
      if (_passwordController.text.isEmpty) {
        _showError('${'auth.password'.tr()} ${'validation.required'.tr()}');
        return;
      }
      await _login();
    }
  }

  Future<void> _login() async {
    if (_phoneController.text.isEmpty || _passwordController.text.isEmpty) {
      _showError('auth.fill_all_fields'.tr());
      return;
    }

    // Validate phone format - Local Jordanian format (079/077/078)
    final phone = _phoneController.text.trim();
    if (!_isValidJordanianPhone(phone)) {
      _showError('auth.phone_format_jordan'.tr());
      return;
    }

    setState(() => _isLoading = true);

    final authNotifier = ref.read(authNotifierProvider.notifier);
    final result = await authNotifier.loginWithPhone(
      phone: _phoneController.text.trim(),
      password: _passwordController.text,
    );

    setState(() => _isLoading = false);

    result.fold(
      (failure) {
        _handleLoginFailure(failure);
      },
      (user) {
        _handleLoginSuccess(user);
      },
    );
  }

  void _handleLoginFailure(Failure failure) {
    String errorMessage;
    
    if (failure is BannedFailure) {
      errorMessage = failure.message;
    } else if (failure is PendingApprovalFailure) {
      errorMessage = failure.message;
    } else if (failure is AuthFailure) {
      errorMessage = 'auth.invalid_credentials'.tr();
    } else if (failure is ValidationFailure) {
      errorMessage = failure.message;
    } else {
      errorMessage = 'auth.login_failed'.tr();
    }
    
    _showError(errorMessage);
  }

  void _handleLoginSuccess(User user) {
    _showSuccess('auth.login_success'.tr());
    
    // Navigation will happen automatically via authStateChanges in main.dart
    // But we can also navigate explicitly if needed
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const HomeScreen()),
        );
      }
    });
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

  /// Toggles between Arabic and English locales
  void _toggleLanguage() {
    if (context.locale == const Locale('en')) {
      context.setLocale(const Locale('ar'));
    } else {
      context.setLocale(const Locale('en'));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.language),
            tooltip: 'auth.change_language'.tr(),
            onPressed: _toggleLanguage,
            style: IconButton.styleFrom(
              foregroundColor: AppColors.primaryOlive,
            ),
          ),
        ],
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
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Logo with glassmorphism effect
                    CircleAvatar(
                      radius: 160, // Increased size
                      backgroundColor: Colors.transparent,
                      child: ClipOval(
                        child: Image.asset(
                          'assets/images/family_logo.png',
                          width: 320, // Increased size
                          height: 320, // Increased size
                          fit: BoxFit.contain, // Prevent distortion
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    
                    // App Title
                    Text(
                      'app.name'.tr(),
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryOlive,
                        letterSpacing: 0.5,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'app.subtitle'.tr(),
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 48),

                    // Login Card
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primaryOlive.withValues(alpha: 0.1),
                            blurRadius: 30,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                           // Phone Number Field
                           TextField(
                             controller: _phoneController,
                             keyboardType: TextInputType.number,
                             textInputAction: TextInputAction.next,
                             autofillHints: const [AutofillHints.telephoneNumber],
                             decoration: InputDecoration(
                               labelText: 'auth.phone_number'.tr(),
                               hintText: 'auth.phone_hint_jordan'.tr(),
                               prefixIcon: const Icon(Icons.phone_outlined),
                                filled: true,
                                fillColor: AppColors.greyLight.withValues(alpha: 0.3),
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
                           const SizedBox(height: 20),

                           // Password Field - Animated visibility based on user status
                           AnimatedCrossFade(
                             firstChild: const SizedBox.shrink(),
                             secondChild: Column(
                               crossAxisAlignment: CrossAxisAlignment.stretch,
                               children: [
                                 TextField(
                                   controller: _passwordController,
                                   obscureText: _obscurePassword,
                                   textInputAction: TextInputAction.done,
                                   onSubmitted: (_) => _handleContinueOrLogin(),
                                   autofillHints: const [AutofillHints.password],
                                   decoration: InputDecoration(
                                     labelText: 'auth.password'.tr(),
                                     hintText: 'auth.password_hint'.tr(),
                                     prefixIcon: const Icon(Icons.lock_outline),
                                     suffixIcon: IconButton(
                                       icon: Icon(
                                         _obscurePassword
                                             ? Icons.visibility_outlined
                                             : Icons.visibility_off_outlined,
                                       ),
                                       onPressed: () {
                                         setState(() {
                                           _obscurePassword = !_obscurePassword;
                                         });
                                       },
                                     ),
                                filled: true,
                                fillColor: AppColors.greyLight.withValues(alpha: 0.3),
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
                                 const SizedBox(height: 12),

                                 // Forgot Password
                                 Align(
                                   alignment: AlignmentDirectional.centerEnd,
                                   child: TextButton(
                                     onPressed: () {
                                       Navigator.of(context).push(
                                         MaterialPageRoute(
                                           builder: (_) => const ForgotPasswordScreen(),
                                         ),
                                       );
                                     },
                                     child: Text(
                                       'auth.forgot_password'.tr(),
                                       style: const TextStyle(
                                         color: AppColors.primaryOlive,
                                         fontWeight: FontWeight.w600,
                                       ),
                                     ),
                                   ),
                                 ),
                                 const SizedBox(height: 8),
                               ],
                             ),
                             crossFadeState: _isUserKnown
                                 ? CrossFadeState.showSecond
                                 : CrossFadeState.showFirst,
                             duration: const Duration(milliseconds: 300),
                           ),

                           // Main Button - Smart Auth: Continue or Login
                           ElevatedButton(
                             onPressed: _isLoading ? null : _handleContinueOrLogin,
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
                                     _isUserKnown ? 'auth.login'.tr() : 'auth.continue'.tr(),
                                     style: const TextStyle(
                                       fontSize: 16,
                                       fontWeight: FontWeight.bold,
                                       letterSpacing: 0.5,
                                     ),
                                   ),
                           ),

                           // Change Number Button - Only visible when user is known
                           if (_isUserKnown)
                             Padding(
                               padding: const EdgeInsets.only(top: 12),
                               child: TextButton.icon(
                                 onPressed: () {
                                   setState(() => _isUserKnown = false);
                                   _passwordController.clear();
                                 },
                                 icon: const Icon(Icons.edit, size: 16),
                                 label: Text(
                                   'auth.change_number'.tr(),
                                   style: const TextStyle(
                                     color: AppColors.textSecondary,
                                     fontSize: 14,
                                   ),
                                 ),
                               ),
                             ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Register Link - Hidden per user request
                    // if (!_isUserKnown)
                    //   Row(
                    //     mainAxisAlignment: MainAxisAlignment.center,
                    //     children: [
                    //       Text(
                    //         'auth.no_account'.tr(),
                    //         style: TextStyle(
                    //           color: AppColors.textSecondary,
                    //         ),
                    //       ),
                    //       TextButton(
                    //         onPressed: () {
                    //           Navigator.of(context).push(
                    //             MaterialPageRoute(
                    //               builder: (_) => const RegisterScreen(),
                    //             ),
                    //           );
                    //         },
                    //         child: Text(
                    //           'auth.create_account'.tr(),
                    //           style: TextStyle(
                    //             color: AppColors.primaryOlive,
                    //             fontWeight: FontWeight.bold,
                    //           ),
                    //         ),
                    //       ),
                    //     ],
                    //   ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
