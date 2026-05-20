import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/app_radius.dart';

/// Color Showcase - Displays the Thingual color system
class ColorShowcaseScreen extends StatelessWidget {
  const ColorShowcaseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Color System', style: AppTextStyles.displaySmall),
            const SizedBox(height: AppSpacing.md),
            Text(
              'Premium Thingual color palette',
              style: AppTextStyles.bodyLargeSecondary,
            ),
            const SizedBox(height: AppSpacing.xxxl),

            // Primary Colors
            Text('Primary Brand Colors', style: AppTextStyles.headingMedium),
            const SizedBox(height: AppSpacing.lg),
            _ColorSwatch(
              name: 'Deep Indigo',
              color: AppColors.deepIndigo,
              hex: '#4338CA',
            ),
            const SizedBox(height: AppSpacing.md),
            _ColorSwatch(
              name: 'Vivid Cyan',
              color: AppColors.vividCyan,
              hex: '#06B6D4',
            ),
            const SizedBox(height: AppSpacing.md),
            _ColorSwatch(name: 'Amber', color: AppColors.amber, hex: '#F59E0B'),
            const SizedBox(height: AppSpacing.xxxl),

            // Neutral Colors
            Text('Neutral Scale', style: AppTextStyles.headingMedium),
            const SizedBox(height: AppSpacing.lg),
            _ColorSwatch(name: 'Ink', color: AppColors.ink, hex: '#0F172A'),
            const SizedBox(height: AppSpacing.md),
            _ColorSwatch(name: 'Cloud', color: AppColors.cloud, hex: '#F8FAFC'),
            const SizedBox(height: AppSpacing.xxxl),

            // Slate Scale
            Text('Slate Grays', style: AppTextStyles.headingMedium),
            const SizedBox(height: AppSpacing.lg),
            _buildSlateScale(),
            const SizedBox(height: AppSpacing.xxxl),

            // Semantic Colors
            Text('Semantic Colors', style: AppTextStyles.headingMedium),
            const SizedBox(height: AppSpacing.lg),
            _ColorSwatch(
              name: 'Success',
              color: AppColors.success,
              hex: '#10B981',
            ),
            const SizedBox(height: AppSpacing.md),
            _ColorSwatch(
              name: 'Warning',
              color: AppColors.warning,
              hex: '#F59E0B',
            ),
            const SizedBox(height: AppSpacing.md),
            _ColorSwatch(name: 'Error', color: AppColors.error, hex: '#EF4444'),
            const SizedBox(height: AppSpacing.xxxl),
          ],
        ),
      ),
    );
  }

  Widget _buildSlateScale() {
    final colors = [
      ('Slate 950', AppColors.slate950),
      ('Slate 900', AppColors.slate900),
      ('Slate 800', AppColors.slate800),
      ('Slate 700', AppColors.slate700),
      ('Slate 600', AppColors.slate600),
      ('Slate 500', AppColors.slate500),
      ('Slate 400', AppColors.slate400),
      ('Slate 300', AppColors.slate300),
      ('Slate 200', AppColors.slate200),
      ('Slate 100', AppColors.slate100),
      ('Slate 50', AppColors.slate50),
    ];

    return Wrap(
      spacing: AppSpacing.md,
      runSpacing: AppSpacing.md,
      children: colors
          .map(
            (item) => Container(
              width: 120,
              height: 80,
              decoration: BoxDecoration(
                color: item.$2,
                borderRadius: AppRadius.borderMd,
                border: Border.all(color: AppColors.borderDefault, width: 1),
              ),
              child: Center(
                child: Text(
                  item.$1,
                  style: AppTextStyles.labelSmall,
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}

class _ColorSwatch extends StatelessWidget {
  final String name;
  final Color color;
  final String hex;

  const _ColorSwatch({
    required this.name,
    required this.color,
    required this.hex,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            color: color,
            borderRadius: AppRadius.borderLg,
            border: Border.all(color: AppColors.borderDefault, width: 1),
            boxShadow: [
              BoxShadow(
                color: color.withOpacity(0.2),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
        ),
        const SizedBox(width: AppSpacing.xl),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(name, style: AppTextStyles.headingSmall),
            const SizedBox(height: AppSpacing.sm),
            Text(hex, style: AppTextStyles.monoMedium),
          ],
        ),
      ],
    );
  }
}
