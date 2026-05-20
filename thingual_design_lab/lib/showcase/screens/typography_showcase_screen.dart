import 'package:flutter/material.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';

/// Typography Showcase - Displays all text styles
class TypographyShowcaseScreen extends StatelessWidget {
  const TypographyShowcaseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Typography System', style: AppTextStyles.displaySmall),
            const SizedBox(height: AppSpacing.md),
            Text(
              'Premium typefaces and styles for Thingual',
              style: AppTextStyles.bodyLargeSecondary,
            ),
            const SizedBox(height: AppSpacing.xxxl),

            // Display Styles
            Text('Display Styles', style: AppTextStyles.headingMedium),
            const SizedBox(height: AppSpacing.lg),
            Text('Display Large (48px)', style: AppTextStyles.displayLarge),
            const SizedBox(height: AppSpacing.xl),
            Text('Display Medium (36px)', style: AppTextStyles.displayMedium),
            const SizedBox(height: AppSpacing.xl),
            Text('Display Small (28px)', style: AppTextStyles.displaySmall),
            const SizedBox(height: AppSpacing.xxxl),

            // Heading Styles
            Text('Heading Styles', style: AppTextStyles.headingMedium),
            const SizedBox(height: AppSpacing.lg),
            Text('Heading Large (24px)', style: AppTextStyles.headingLarge),
            const SizedBox(height: AppSpacing.xl),
            Text('Heading Medium (20px)', style: AppTextStyles.headingMedium),
            const SizedBox(height: AppSpacing.xl),
            Text('Heading Small (16px)', style: AppTextStyles.headingSmall),
            const SizedBox(height: AppSpacing.xxxl),

            // Body Styles
            Text('Body Styles', style: AppTextStyles.headingMedium),
            const SizedBox(height: AppSpacing.lg),
            Text(
              'Body Large (16px) - Primary text, used for main content and descriptions throughout the application.',
              style: AppTextStyles.bodyLarge,
            ),
            const SizedBox(height: AppSpacing.xl),
            Text(
              'Body Medium (14px) - Standard text used for body copy, descriptions, and general content.',
              style: AppTextStyles.bodyMedium,
            ),
            const SizedBox(height: AppSpacing.xl),
            Text(
              'Body Small (12px) - Supporting text, metadata, and secondary information.',
              style: AppTextStyles.bodySmall,
            ),
            const SizedBox(height: AppSpacing.xxxl),

            // Label Styles
            Text('Label Styles', style: AppTextStyles.headingMedium),
            const SizedBox(height: AppSpacing.lg),
            Text('Label Large (14px)', style: AppTextStyles.labelLarge),
            const SizedBox(height: AppSpacing.xl),
            Text('Label Medium (12px)', style: AppTextStyles.labelMedium),
            const SizedBox(height: AppSpacing.xl),
            Text('Label Small (11px)', style: AppTextStyles.labelSmall),
            const SizedBox(height: AppSpacing.xxxl),

            // Monospace Styles
            Text('Monospace (Technical)', style: AppTextStyles.headingMedium),
            const SizedBox(height: AppSpacing.lg),
            Text(
              'const myVariable = "technical-label"',
              style: AppTextStyles.monoLarge,
            ),
            const SizedBox(height: AppSpacing.xl),
            Text(
              'function_name() { return value; }',
              style: AppTextStyles.monoMedium,
            ),
            const SizedBox(height: AppSpacing.xl),
            Text('api_endpoint: /v1/translate', style: AppTextStyles.monoSmall),
            const SizedBox(height: AppSpacing.xxxl),

            // Text Color Variants
            Text('Text Color Variants', style: AppTextStyles.headingMedium),
            const SizedBox(height: AppSpacing.lg),
            Text(
              'Primary text color - Maximum contrast and readability',
              style: AppTextStyles.bodyLarge,
            ),
            const SizedBox(height: AppSpacing.xl),
            Text(
              'Secondary text color - Reduced emphasis for supporting content',
              style: AppTextStyles.bodyLargeSecondary,
            ),
            const SizedBox(height: AppSpacing.xxxl),
          ],
        ),
      ),
    );
  }
}
