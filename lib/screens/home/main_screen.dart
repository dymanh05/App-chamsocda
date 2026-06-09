import 'package:flutter/material.dart';
import '../../utils/app_colors.dart';
import '../../widgets/bottom_nav_bar.dart';
import '../home/home_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  // Chỉ dùng HomeScreen thật, còn lại placeholder tạm
  // Thành viên khác sẽ thay thế sau
  final List<Widget> _screens = const [
    HomeScreen(),
    _PlaceholderScreen(emoji: '🌿', label: 'Routine'),
    _PlaceholderScreen(emoji: '🔬', label: 'Scan da'),
    _PlaceholderScreen(emoji: '📈', label: 'Tiến trình'),
    _PlaceholderScreen(emoji: '👤', label: 'Hồ sơ'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
      ),
    );
  }
}

// Placeholder tạm — KHÔNG cần import file của thành viên khác
class _PlaceholderScreen extends StatelessWidget {
  final String emoji;
  final String label;

  const _PlaceholderScreen({required this.emoji, required this.label});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(emoji, style: const TextStyle(fontSize: 64)),
            const SizedBox(height: 16),
            Text(
              label,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Thành viên khác đang phát triển...',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}