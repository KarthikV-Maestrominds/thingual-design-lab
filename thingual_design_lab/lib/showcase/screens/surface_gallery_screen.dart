import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_shadows.dart';
import '../../core/theme/app_gradients.dart';

/// Surface Gallery - Showcases cards, surfaces, and depth effects
class SurfaceGalleryScreen extends StatelessWidget {
  const SurfaceGalleryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Surface Components', style: AppTextStyles.displaySmall),
            const SizedBox(height: AppSpacing.md),
            Text(
              'Elevation, glassmorphism, and neumorphic surfaces',
              style: AppTextStyles.bodyLargeSecondary,
            ),
            const SizedBox(height: AppSpacing.xxxl),

            // Basic Card
            Text('Basic Card', style: AppTextStyles.headingMedium),
            const SizedBox(height: AppSpacing.lg),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.xl),
              decoration: BoxDecoration(
                color: AppColors.slate900,
                borderRadius: AppRadius.borderXl,
                border: Border.all(color: AppColors.borderDefault, width: 1),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Card Title', style: AppTextStyles.headingSmall),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    'A clean, minimal card surface with subtle border and depth.',
                    style: AppTextStyles.bodyMediumSecondary,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xxxl),

            // Elevated Card
            Text(
              'Elevated Card (With Shadow)',
              style: AppTextStyles.headingMedium,
            ),
            const SizedBox(height: AppSpacing.lg),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.xl),
              decoration: BoxDecoration(
                color: AppColors.slate900,
                borderRadius: AppRadius.borderXl,
                border: Border.all(color: AppColors.borderDefault, width: 1),
                boxShadow: AppShadows.medium,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Elevated Surface', style: AppTextStyles.headingSmall),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    'Card with medium elevation shadow for hierarchy.',
                    style: AppTextStyles.bodyMediumSecondary,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xxxl),

            // Glass Morphism Card
            Text('Glassmorphism Surface', style: AppTextStyles.headingMedium),
            const SizedBox(height: AppSpacing.lg),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.xl),
              decoration: BoxDecoration(
                color: AppColors.slate800.withOpacity(0.4),
                borderRadius: AppRadius.borderXl,
                border: Border.all(
                  color: AppColors.vividCyan.withOpacity(0.3),
                  width: 1,
                ),
                boxShadow: AppShadows.soft,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Glass Surface', style: AppTextStyles.headingSmall),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    'Translucent surface with subtle cyan border for premium feel.',
                    style: AppTextStyles.bodyMediumSecondary,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xxxl),

            // Gradient Card
            Text('Gradient Surface', style: AppTextStyles.headingMedium),
            const SizedBox(height: AppSpacing.lg),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.xl),
              decoration: BoxDecoration(
                gradient: AppGradients.primaryCta,
                borderRadius: AppRadius.borderXl,
                boxShadow: AppShadows.medium,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Gradient Surface',
                    style: AppTextStyles.headingSmall.copyWith(
                      color: AppColors.cloud,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    'Premium gradient surface for primary content areas.',
                    style: AppTextStyles.bodyMediumSecondary.copyWith(
                      color: AppColors.cloud,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xxxl),

            // Neumorphic Surface
            Text('Neumorphic Accents', style: AppTextStyles.headingMedium),
            const SizedBox(height: AppSpacing.lg),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.xl),
              decoration: BoxDecoration(
                color: AppColors.slate800,
                borderRadius: AppRadius.borderXl,
                boxShadow: AppShadows.neumorphicInner,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Neumorphic Feel', style: AppTextStyles.headingSmall),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    'Subtle depth with internal shadows for a refined, tactile appearance.',
                    style: AppTextStyles.bodyMediumSecondary,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xxxl),

            // Glow Effects
            Text('Glow Effects', style: AppTextStyles.headingMedium),
            const SizedBox(height: AppSpacing.lg),
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 120,
                    decoration: BoxDecoration(
                      color: AppColors.slate900,
                      borderRadius: AppRadius.borderLg,
                      border: Border.all(
                        color: AppColors.vividCyan.withOpacity(0.5),
                        width: 1,
                      ),
                      boxShadow: AppShadows.glowCyan,
                    ),
                    child: Center(
                      child: Text(
                        'Cyan Glow',
                        style: AppTextStyles.labelLarge.copyWith(
                          color: AppColors.vividCyan,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.lg),
                Expanded(
                  child: Container(
                    height: 120,
                    decoration: BoxDecoration(
                      color: AppColors.slate900,
                      borderRadius: AppRadius.borderLg,
                      border: Border.all(
                        color: AppColors.deepIndigo.withOpacity(0.5),
                        width: 1,
                      ),
                      boxShadow: AppShadows.glowIndigo,
                    ),
                    child: Center(
                      child: Text(
                        'Indigo Glow',
                        style: AppTextStyles.labelLarge.copyWith(
                          color: AppColors.deepIndigo,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xxxl),
          ],
        ),
      ),
    );
  }
}
