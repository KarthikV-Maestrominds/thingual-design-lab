import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/app_radius.dart';

/// Motion Playground - Experimental animations and transitions
class MotionPlaygroundScreen extends StatefulWidget {
  const MotionPlaygroundScreen({super.key});

  @override
  State<MotionPlaygroundScreen> createState() => _MotionPlaygroundScreenState();
}

class _MotionPlaygroundScreenState extends State<MotionPlaygroundScreen>
    with TickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Motion & Animation', style: AppTextStyles.displaySmall),
            const SizedBox(height: AppSpacing.md),
            Text(
              'Smooth, intentional motion and animation effects',
              style: AppTextStyles.bodyLargeSecondary,
            ),
            const SizedBox(height: AppSpacing.xxxl),

            // Scale Animation
            Text('Scale Animation', style: AppTextStyles.headingMedium),
            const SizedBox(height: AppSpacing.lg),
            Center(
              child: ScaleTransition(
                scale: Tween<double>(begin: 0.8, end: 1.2).animate(
                  CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
                ),
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppColors.deepIndigo, AppColors.vividCyan],
                    ),
                    borderRadius: AppRadius.borderLg,
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.xxxl),

            // Opacity Animation
            Text('Opacity Animation', style: AppTextStyles.headingMedium),
            const SizedBox(height: AppSpacing.lg),
            Center(
              child: FadeTransition(
                opacity: Tween<double>(begin: 0.3, end: 1.0).animate(
                  CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
                ),
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: AppColors.vividCyan,
                    borderRadius: AppRadius.borderLg,
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.xxxl),

            // Slide Animation
            Text('Slide Animation', style: AppTextStyles.headingMedium),
            const SizedBox(height: AppSpacing.lg),
            Center(
              child: SlideTransition(
                position:
                    Tween<Offset>(
                      begin: const Offset(-0.3, 0),
                      end: const Offset(0.3, 0),
                    ).animate(
                      CurvedAnimation(
                        parent: _controller,
                        curve: Curves.easeInOut,
                      ),
                    ),
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: AppColors.amber,
                    borderRadius: AppRadius.borderLg,
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.xxxl),

            // Rotation Animation
            Text('Rotation Animation', style: AppTextStyles.headingMedium),
            const SizedBox(height: AppSpacing.lg),
            Center(
              child: RotationTransition(
                turns: Tween<double>(begin: 0, end: 1).animate(_controller),
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: AppColors.deepIndigo,
                    borderRadius: AppRadius.borderLg,
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.xxxl),

            // Timing Information
            Text('Motion Timing', style: AppTextStyles.headingMedium),
            const SizedBox(height: AppSpacing.lg),
            _MotionTimingCard(
              title: 'Ultra Fast',
              duration: '100ms',
              description: 'Quick feedback, micro-interactions',
            ),
            const SizedBox(height: AppSpacing.md),
            _MotionTimingCard(
              title: 'Fast',
              duration: '150ms',
              description: 'Button press, hover states',
            ),
            const SizedBox(height: AppSpacing.md),
            _MotionTimingCard(
              title: 'Normal',
              duration: '250ms',
              description: 'Standard transitions, page changes',
            ),
            const SizedBox(height: AppSpacing.md),
            _MotionTimingCard(
              title: 'Slow',
              duration: '350ms',
              description: 'Entrance animations, modals',
            ),
            const SizedBox(height: AppSpacing.md),
            _MotionTimingCard(
              title: 'Slower',
              duration: '500ms',
              description: 'Large content transitions',
            ),
            const SizedBox(height: AppSpacing.xxxl),
          ],
        ),
      ),
    );
  }
}

class _MotionTimingCard extends StatelessWidget {
  final String title;
  final String duration;
  final String description;

  const _MotionTimingCard({
    required this.title,
    required this.duration,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.slate800.withOpacity(0.5),
        borderRadius: AppRadius.borderMd,
        border: Border.all(color: AppColors.borderDefault, width: 1),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTextStyles.labelLarge),
                const SizedBox(height: AppSpacing.sm),
                Text(description, style: AppTextStyles.bodySmallSecondary),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.lg),
          Text(
            duration,
            style: AppTextStyles.monoLarge.copyWith(color: AppColors.vividCyan),
          ),
        ],
      ),
    );
  }
}
