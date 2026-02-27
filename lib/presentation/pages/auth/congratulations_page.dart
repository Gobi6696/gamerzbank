import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/utils/dimensions.dart';
import '../../widgets/custom_primary_button.dart';
import '../dashboard/dashboard_page.dart';

class CongratulationsPage extends StatefulWidget {
  const CongratulationsPage({super.key});

  @override
  State<CongratulationsPage> createState() => _CongratulationsPageState();
}

class _CongratulationsPageState extends State<CongratulationsPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _animController;
  late Animation<double> _scaleAnim;
  late Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _scaleAnim = CurvedAnimation(
      parent: _animController,
      curve: Curves.elasticOut,
    );
    _fadeAnim = CurvedAnimation(parent: _animController, curve: Curves.easeIn);
    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.lg),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Spacer(),

              // ── Gold Badge Icon ───────────────────────────
              ScaleTransition(
                scale: _scaleAnim,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Outer glow
                    Container(
                      width: 160,
                      height: 160,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.primary.withValues(alpha: 0.12),
                      ),
                    ),
                    // Badge shape
                    CustomPaint(
                      size: const Size(120, 120),
                      painter: _BadgePainter(),
                      child: const SizedBox(width: 120, height: 120),
                    ),
                    // Checkmark
                    const Icon(
                      Icons.check_rounded,
                      size: 52,
                      color: Colors.black87,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppDimensions.xl),

              // ── Text ──────────────────────────────────────
              FadeTransition(
                opacity: _fadeAnim,
                child: Column(
                  children: [
                    Text(
                      AppStrings.congratulations,
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                    ),
                    const SizedBox(height: AppDimensions.sm),
                    const Text(
                      AppStrings.onboardingComplete,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),

              const Spacer(),

              // ── Continue Button ───────────────────────────
              CustomPrimaryButton(
                text: AppStrings.continueText,
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const DashboardPage()),
                  );
                },
              ),
              const SizedBox(height: AppDimensions.md),
            ],
          ),
        ),
      ),
    );
  }
}

/// Custom painter that draws a scalloped badge/seal shape filled with gold gradient
class _BadgePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final r = size.width / 2;
    const petals = 12;
    const innerR = 0.80;
    const outerBump = 0.12;

    final path = Path();
    for (int i = 0; i < petals * 2; i++) {
      final angle = (i * 3.14159265358979 / petals) - 3.14159265358979 / 2;
      final radius = r * (i.isEven ? 1.0 : (innerR - outerBump));
      final x = cx + radius * _cos(angle);
      final y = cy + radius * _sin(angle);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    path.close();

    final paint = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFFFFD95A), Color(0xFFD4A017)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ).createShader(Rect.fromCircle(center: Offset(cx, cy), radius: r));

    canvas.drawPath(path, paint);
  }

  double _cos(double angle) => _trig(angle, true);
  double _sin(double angle) => _trig(angle, false);

  double _trig(double angle, bool isCos) {
    // Dart's math is available, use dart:math via import at top
    // Fallback inline: use Taylor series approximation for small-angle or just import dart:math
    // Since we can't import inside painter, we use a simple approach
    final normalized = angle % (2 * 3.14159265358979);
    if (isCos) {
      return _cosImpl(normalized);
    } else {
      return _sinImpl(normalized);
    }
  }

  double _cosImpl(double x) {
    double result = 1;
    double term = 1;
    for (int i = 1; i <= 10; i++) {
      term *= -x * x / ((2 * i - 1) * (2 * i));
      result += term;
    }
    return result;
  }

  double _sinImpl(double x) {
    double result = x;
    double term = x;
    for (int i = 1; i <= 10; i++) {
      term *= -x * x / ((2 * i) * (2 * i + 1));
      result += term;
    }
    return result;
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
