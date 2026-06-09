import 'package:flutter/material.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_constants.dart';
import '../../widgets/custom_button.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<_OnboardingData> _pages = const [
    _OnboardingData(
      emoji: '🌿',
      title: 'Hiểu da của bạn',
      subtitle: 'Phân tích loại da chỉ trong 2 phút\nvà nhận kết quả cá nhân hoá',
      color: Color(0xFFEAF3EF),
      accentColor: Color(0xFF4A7C6F),
    ),
    _OnboardingData(
      emoji: '✨',
      title: 'Routine đúng cho bạn',
      subtitle: 'Lịch chăm sóc da buổi sáng và tối\nphù hợp với lối sống của bạn',
      color: Color(0xFFF5EEE6),
      accentColor: Color(0xFFD4956A),
    ),
    _OnboardingData(
      emoji: '📈',
      title: 'Theo dõi tiến trình',
      subtitle: 'Ghi lại hành trình cải thiện da\nvà nhìn thấy sự thay đổi rõ rệt',
      color: Color(0xFFEEF0F8),
      accentColor: Color(0xFF5B6BAB),
    ),
  ];

  void _nextPage() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      _goToLogin();
    }
  }

  void _goToLogin() {
  Navigator.pushReplacementNamed(context, '/main');
}
  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // Page content
          PageView.builder(
            controller: _pageController,
            onPageChanged: (i) => setState(() => _currentPage = i),
            itemCount: _pages.length,
            itemBuilder: (_, i) => _OnboardingPage(data: _pages[i]),
          ),

          // Top: skip button
          SafeArea(
            child: Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: TextButton(
                  onPressed: _goToLogin,
                  child: const Text(
                    'Bỏ qua',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Bottom controls
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                child: Column(
                  children: [
                    // Dots indicator
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        _pages.length,
                        (i) => AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          width: _currentPage == i ? 24 : 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: _currentPage == i
                                ? _pages[_currentPage].accentColor
                                : AppColors.textHint,
                            borderRadius: BorderRadius.circular(100),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 28),

                    // Next / Get started button
                    CustomButton(
                      label: _currentPage == _pages.length - 1
                          ? 'Bắt đầu ngay'
                          : 'Tiếp theo',
                      onPressed: _nextPage,
                    ),
                    const SizedBox(height: 12),

                    // Already have account
                    if (_currentPage == _pages.length - 1)
                      TextButton(
                        onPressed: _goToLogin,
                        child: RichText(
                          text: const TextSpan(
                            text: 'Đã có tài khoản? ',
                            style: TextStyle(
                                color: AppColors.textSecondary, fontSize: 14),
                            children: [
                              TextSpan(
                                text: 'Đăng nhập',
                                style: TextStyle(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OnboardingPage extends StatelessWidget {
  final _OnboardingData data;

  const _OnboardingPage({required this.data});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 80),

          // Illustration circle
          Container(
            width: 220,
            height: 220,
            decoration: BoxDecoration(
              color: data.color,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                data.emoji,
                style: const TextStyle(fontSize: 90),
              ),
            ),
          ),

          const SizedBox(height: 48),

          Text(
            data.title,
            style: AppConstants.displayMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Text(
            data.subtitle,
            style: AppConstants.bodyLarge.copyWith(height: 1.7),
            textAlign: TextAlign.center,
          ),

          const Spacer(),
        ],
      ),
    );
  }
}

class _OnboardingData {
  final String emoji;
  final String title;
  final String subtitle;
  final Color color;
  final Color accentColor;

  const _OnboardingData({
    required this.emoji,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.accentColor,
  });
}