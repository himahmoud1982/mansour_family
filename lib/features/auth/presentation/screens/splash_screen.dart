import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mansour_family/core/theme/app_colors.dart';
import 'package:mansour_family/features/auth/presentation/providers/auth_provider.dart';
import 'package:mansour_family/features/auth/presentation/screens/login_screen.dart';
import 'package:mansour_family/features/auth/presentation/screens/pending_approval_screen.dart';
import 'package:mansour_family/features/user/presentation/screens/home_screen.dart';

/// Splash Screen - Premium First Impression
/// 
/// This screen serves as the entry point and decision maker for user navigation:
/// - Not Logged In → LoginScreen
/// - Logged In & Active → HomeScreen
/// - Logged In & Pending → PendingApprovalScreen
/// - Logged In & Banned → LoginScreen (with logout)
class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _initAnimations();
    _checkAuthAndNavigate();
  }

  void _initAnimations() {
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    // Fade in animation
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    // Scale up animation (subtle)
    _scaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutBack,
    ));

    _animationController.forward();
  }

  Future<void> _checkAuthAndNavigate() async {
    // Simulated delay to let user see the logo (2 seconds)
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    // Check authentication status
    final authState = ref.read(authNotifierProvider);
    final currentUser = ref.read(currentUserProvider);

    if (currentUser == null) {
      // Not logged in → Navigate to LoginScreen
      _navigateTo(const LoginScreen());
    } else if (authState.user != null) {
      final user = authState.user!;

      if (user.isAllowed) {
        // Logged In & Active → Navigate to HomeScreen
        _navigateTo(const HomeScreen());
      } else if (user.isPendingApproval) {
        // Logged In & Pending → Navigate to PendingApprovalScreen
        _navigateTo(PendingApprovalScreen(
          userName: user.displayName ?? user.email,
        ));
      } else {
        // Logged In & Banned → Logout and navigate to LoginScreen
        await ref.read(authNotifierProvider.notifier).logout();
        _navigateTo(const LoginScreen());
      }
    } else {
      // Default to LoginScreen
      _navigateTo(const LoginScreen());
    }
  }

  void _navigateTo(Widget screen) {
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => screen),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        // Gradient Background: Dark Olive Green to slightly lighter Olive
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF4B5320), // Dark Olive Green
              Color(0xFF556B2F), // Primary Olive
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Spacer(flex: 2),

                // Logo with animations
                AnimatedBuilder(
                  animation: _animationController,
                  builder: (context, child) {
                    return FadeTransition(
                      opacity: _fadeAnimation,
                      child: ScaleTransition(
                        scale: _scaleAnimation,
                        child: child,
                      ),
                    );
                  },
                  child: _buildLogo(),
                ),

                const SizedBox(height: 32),

                // App Name
                AnimatedBuilder(
                  animation: _animationController,
                  builder: (context, child) {
                    return FadeTransition(
                      opacity: _fadeAnimation,
                      child: child,
                    );
                  },
                  child: _buildAppName(),
                ),

                const SizedBox(height: 8),

                // Tagline
                AnimatedBuilder(
                  animation: _animationController,
                  builder: (context, child) {
                    return FadeTransition(
                      opacity: _fadeAnimation,
                      child: child,
                    );
                  },
                  child: _buildTagline(),
                ),

                const Spacer(flex: 3),

                // Loading Indicator
                _buildLoadingIndicator(),

                const SizedBox(height: 16),

                // Version Number
                _buildVersionNumber(),

                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLogo() {
    return CircleAvatar(
      radius: 60,
      backgroundColor: Colors.transparent,
      child: ClipOval(
        child: Image.asset(
          'assets/images/family_logo.png',
          width: 120,
          height: 120,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) {
            // Fallback if image not found
            return Icon(
              Icons.family_restroom,
              size: 60,
              color: AppColors.primaryOlive,
            );
          },
        ),
      ),
    );
  }

  Widget _buildAppName() {
    return Text(
      'Al-Mansour Al-Mahsiri',
      style: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: AppColors.secondaryGold,
        letterSpacing: 1.2,
        shadows: [
          Shadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
    );
  }

  Widget _buildTagline() {
    return Text(
      'Family Connectivity & Heritage',
      style: TextStyle(
        fontSize: 14,
        color: AppColors.white.withOpacity(0.8),
        letterSpacing: 0.5,
      ),
    );
  }

  Widget _buildLoadingIndicator() {
    return SizedBox(
      width: 40,
      height: 40,
      child: CircularProgressIndicator(
        strokeWidth: 3,
        valueColor: const AlwaysStoppedAnimation<Color>(
          AppColors.secondaryGold,
        ),
      ),
    );
  }

  Widget _buildVersionNumber() {
    return Text(
      'v1.0.0',
      style: TextStyle(
        fontSize: 12,
        color: AppColors.white.withOpacity(0.5),
        letterSpacing: 1.0,
      ),
    );
  }
}
