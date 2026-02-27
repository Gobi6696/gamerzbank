import 'package:flutter/material.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../data/models/onboarding_model.dart';
import '../../widgets/custom_primary_button.dart';
import '../auth/register_page.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingItem> _items = [
    OnboardingItem(
      title: AppStrings.onboardingTitle1,
      description: AppStrings.onboardingDesc1,
      image: AppAssets.onboarding1,
    ),
    OnboardingItem(
      title: AppStrings.onboardingTitle1,
      description: AppStrings.onboardingDesc1,
      image: AppAssets.onboarding2,
    ),
    OnboardingItem(
      title: AppStrings.onboardingTitle1,
      description: AppStrings.onboardingDesc1,
      image: AppAssets.onboarding3,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Image
          PageView.builder(
            controller: _pageController,
            onPageChanged: (value) => setState(() => _currentPage = value),
            itemCount: _items.length,
            itemBuilder: (context, index) {
              return Stack(
                fit: StackFit.expand,
                children: [
                  if (index == 0)
                    _buildMosaicBackground()
                  else
                    Image.asset(_items[index].image, fit: BoxFit.cover),
                  // Gradient Overlay
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          index == 0 ? Colors.transparent : Colors.transparent,
                          AppColors.background.withValues(alpha: 0.5),
                          AppColors.background,
                        ],
                        stops: const [0.5, 0.7, 1.0],
                      ),
                    ),
                  ),
                ],
              );
            },
          ),

          // Content
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Spacer(),
                  Text(
                    _items[_currentPage].title,
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w600,
                      height: 1.25,
                      fontFamily: 'Inter',
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    _items[_currentPage].description,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      height: 1.66,
                      fontFamily: 'Inter',
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Page Indicator
                  Row(
                    children: List.generate(
                      _items.length,
                      (index) => Container(
                        margin: const EdgeInsets.only(right: 4),
                        width: index == _currentPage ? 24 : 8,
                        height: 4,
                        decoration: BoxDecoration(
                          color: index == _currentPage
                              ? Colors.white
                              : Colors.white.withValues(alpha: 0.3),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                  // Next Button
                  Center(
                    child: CustomPrimaryButton(
                      text: AppStrings.next,
                      width: 328,
                      onPressed: () {
                        if (_currentPage < _items.length - 1) {
                          _pageController.nextPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeIn,
                          );
                        } else {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const RegisterPage(),
                            ),
                          );
                        }
                      },
                    ),
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMosaicBackground() {
    return Container(
      padding: const EdgeInsets.only(top: 40, left: 12, right: 12, bottom: 200),
      child: Column(
        children: [
          Expanded(
            child: _buildMosaicRow([
              AppAssets.image1,
              AppAssets.image2,
              AppAssets.image3,
            ]),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: _buildMosaicRow(
              [AppAssets.image4, AppAssets.image5, AppAssets.image6],
              flexRatio: [1, 2, 1],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: _buildMosaicRow([
              AppAssets.image7,
              AppAssets.image8,
              AppAssets.image9,
            ]),
          ),
        ],
      ),
    );
  }

  Widget _buildMosaicRow(List<String> images, {List<int>? flexRatio}) {
    return Row(
      children: [
        for (int i = 0; i < images.length; i++) ...[
          Expanded(
            flex: flexRatio != null ? flexRatio[i] : 1,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                image: DecorationImage(
                  image: AssetImage(images[i]),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          if (i < images.length - 1) const SizedBox(width: 8),
        ],
      ],
    );
  }
}
