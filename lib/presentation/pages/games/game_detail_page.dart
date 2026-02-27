import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/utils/dimensions.dart';

class GameDetailPage extends StatelessWidget {
  final String title;
  final String imagePath;

  const GameDetailPage({
    super.key,
    required this.title,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Stack(
          children: [
            // Header
            Positioned(
              top: 10,
              left: 0,
              right: 0,
              child: _buildHeader(context),
            ),

            // Divider Line
            // width: 360; height: 0px; top: 80px; border-width: 1px; border: 1px solid #FFFFFF1A
            Positioned(
              top: 80,
              left: 0,
              right: 0,
              child: Container(
                height: 1,
                color: const Color(0x1AFFFFFF), // #FFFFFF1A
              ),
            ),

            // Title Text
            // font-family: Inter; font-weight: 600; font-style: Italic; font-size: 16px; line-height: 22px;
            Positioned(
              top: 90,
              left: 0,
              right: 0,
              child: Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w600,
                  fontStyle: FontStyle.italic,
                  fontSize: 16,
                  height: 22 / 16, // line-height: 22px / font-size: 16px
                  color: AppColors.primary,
                ),
              ),
            ),

            // Game Banner Image
            // width: 330; height: 141; top: 130px; left: 15px; border-radius: 8px;
            Positioned(
              top: 130,
              left: 15,
              child: Container(
                width: 330,
                height: 141,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    imagePath,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: AppColors.secondary,
                        child: const Icon(
                          Icons.image,
                          color: Colors.white24,
                          size: 40,
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),

            // Placeholder for other content seen in screenshot (dark cards below)
            Positioned(
              top: 290,
              left: 15,
              right: 15,
              bottom: 0,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.black26,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(20),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppDimensions.md),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Back Button
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.05),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.arrow_back_ios_new_rounded,
                color: Colors.white,
                size: 18,
              ),
            ),
          ),

          Image.asset(
            AppAssets.logo,
            height: 26,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) => const Text(
              'GB',
              style: TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
                fontSize: 24,
                letterSpacing: 2,
              ),
            ),
          ),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 207, 170, 22),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.account_balance_wallet_rounded,
                  color: Colors.white,
                  size: 14,
                ),
                const SizedBox(width: 6),
                const Text(
                  '₹200',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(width: 6),
                Container(
                  width: 16,
                  height: 16,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.add,
                    color: AppColors.primary,
                    size: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
