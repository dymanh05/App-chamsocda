import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'utils/app_colors.dart';
import 'utils/app_constants.dart';

// Screens - Thành viên Mạnh
import 'screens/home/onboarding_screen.dart';
import 'screens/home/main_screen.dart';
import 'screens/home/home_screen.dart';

// Screens - Thành viên khác (sẽ được fill vào sau)
import 'screens/auth/login_screen.dart';
import 'screens/auth/register_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Status bar trong suốt
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
  ));

  // Chỉ cho portrait
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  runApp(const GlowCareApp());
}

class GlowCareApp extends StatelessWidget {
  const GlowCareApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: _buildTheme(),

      // --- Routing ---
      initialRoute: '/onboarding',
      routes: {
        '/onboarding': (_) => const OnboardingScreen(),
        '/login': (_) => const LoginScreen(),
        '/register': (_) => const RegisterScreen(),
        '/main': (_) => const MainScreen(),
        '/home': (_) => const HomeScreen(),
      },

      // Fallback nếu route không tồn tại
      onUnknownRoute: (settings) => MaterialPageRoute(
        builder: (_) => const _NotFoundScreen(),
      ),
    );
  }

  ThemeData _buildTheme() {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        brightness: Brightness.light,
        background: AppColors.background,
        surface: AppColors.surface,
        primary: AppColors.primary,
        secondary: AppColors.accent,
        error: AppColors.error,
      ),
      scaffoldBackgroundColor: AppColors.background,

      // AppBar theme
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.background,
        elevation: 0,
        scrolledUnderElevation: 0,
        titleTextStyle: AppConstants.headlineMedium,
        iconTheme: IconThemeData(color: AppColors.textPrimary),
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.dark,
        ),
      ),

      // Font
      fontFamily: 'Nunito', // Thêm vào pubspec.yaml
      
      // Ripple effect nhẹ
      splashColor: AppColors.primarySurface,
      highlightColor: Colors.transparent,
    );
  }
}

/// Màn hình 404 nội bộ
class _NotFoundScreen extends StatelessWidget {
  const _NotFoundScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('🗺️', style: TextStyle(fontSize: 60)),
            const SizedBox(height: 16),
            const Text('Màn hình không tồn tại',
                style: AppConstants.headlineMedium),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () =>
                  Navigator.pushReplacementNamed(context, '/main'),
              child: const Text('Về trang chủ',
                  style: TextStyle(color: AppColors.primary)),
            ),
          ],
        ),
      ),
    );
  }
}