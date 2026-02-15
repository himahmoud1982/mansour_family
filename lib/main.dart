import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:mansour_family/core/theme/app_theme.dart';
import 'package:mansour_family/core/services/background_task_service.dart';
import 'package:mansour_family/core/routes/app_router.dart';
import 'package:mansour_family/features/auth/presentation/screens/splash_screen.dart';
import 'package:mansour_family/injection_container.dart';
import 'firebase_options.dart';

void main() async {
  // 1. Ensure Flutter binding is ready
  WidgetsFlutterBinding.ensureInitialized();
  
  // 2. Initialize Localization (CRITICAL STEP - must be before Firebase)
  await EasyLocalization.ensureInitialized();
  
  // 3. Initialize Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  
  // 4. Initialize Hive for local storage
  await Hive.initFlutter();
  
  // 5. Initialize Background Task Service (Workmanager)
  // Must be initialized after Firebase to ensure Firebase is available in background
  await BackgroundTaskService.initialize();
  
  // 6. Run App wrapped in EasyLocalization and ProviderScope
  // IMPORTANT: ProviderScope must be INSIDE EasyLocalization to ensure
  // localization is available when providers are initialized
  runApp(
    EasyLocalization(
      supportedLocales: const [
        Locale('ar'), // Arabic (default)
        Locale('en'), // English
      ],
      path: 'assets/translations',
      fallbackLocale: const Locale('ar'),
      startLocale: const Locale('ar'),
      saveLocale: true,
      useOnlyLangCode: true,
      child: const ProviderScope(
        child: MansourFamilyApp(),
      ),
    ),
  );
}

class MansourFamilyApp extends ConsumerWidget {
  const MansourFamilyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ScreenUtilInit(
      designSize: const Size(360, 690), // Standard mobile design size
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          title: 'app.title'.tr(),
          debugShowCheckedModeBanner: false,
          
          // Localization
          localizationsDelegates: context.localizationDelegates,
          supportedLocales: context.supportedLocales,
          locale: context.locale,
          
          // RTL Support - automatically handled by EasyLocalization
          // Arabic locale will automatically set textDirection to RTL
          
          // Theme
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: ThemeMode.light,
          
          // Navigation - Centralized AppRouter
          onGenerateRoute: AppRouter.onGenerateRoute,
          initialRoute: AppRouter.splash,
        );
      },
    );
  }
}
