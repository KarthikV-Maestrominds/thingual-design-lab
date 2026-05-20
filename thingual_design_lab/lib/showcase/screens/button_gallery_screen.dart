import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';
import '../../components/buttons/index.dart';

/// Button Gallery - Showcases all available button styles
class ButtonGalleryScreen extends StatefulWidget {
  const ButtonGalleryScreen({super.key});

  @override
  State<ButtonGalleryScreen> createState() => _ButtonGalleryScreenState();
}

class _ButtonGalleryScreenState extends State<ButtonGalleryScreen> {
  bool _showLoading = false;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            Text('Button Components', style: AppTextStyles.displaySmall),
            const SizedBox(height: AppSpacing.md),
            Text(
              'Premium, interactive button components for Thingual',
              style: AppTextStyles.bodyLargeSecondary,
            ),
            const SizedBox(height: AppSpacing.xxxl),

            // Primary Buttons
            Text('Primary Button', style: AppTextStyles.headingMedium),
            const SizedBox(height: AppSpacing.lg),
            PrimaryButton(
              label: 'Get Started',
              onPressed: () => _showSnackbar('Primary button pressed!'),
            ),
            const SizedBox(height: AppSpacing.md),
            PrimaryButton(
              label: 'With Icon',
              icon: Icons.arrow_forward,
              onPressed: () => _showSnackbar('Icon button pressed!'),
            ),
            const SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Expanded(
                  child: PrimaryButton(
                    label: _showLoading ? 'Loading...' : 'Loading State',
                    onPressed: () =>
                        setState(() => _showLoading = !_showLoading),
                    isLoading: _showLoading,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            PrimaryButton(label: 'Disabled', onPressed: null, isDisabled: true),
            const SizedBox(height: AppSpacing.xxxl),

            // Secondary Buttons
            Text('Secondary Button', style: AppTextStyles.headingMedium),
            const SizedBox(height: AppSpacing.lg),
            SecondaryButton(
              label: 'Learn More',
              onPressed: () => _showSnackbar('Secondary button pressed!'),
            ),
            const SizedBox(height: AppSpacing.md),
            SecondaryButton(
              label: 'Settings',
              icon: Icons.settings,
              onPressed: () => _showSnackbar('Settings pressed!'),
            ),
            const SizedBox(height: AppSpacing.md),
            SecondaryButton(
              label: 'Disabled',
              onPressed: null,
              isDisabled: true,
            ),
            const SizedBox(height: AppSpacing.xxxl),

            // AI Action Buttons
            Text('AI Action Button', style: AppTextStyles.headingMedium),
            const SizedBox(height: AppSpacing.lg),
            Center(
              child: Wrap(
                spacing: AppSpacing.xl,
                children: [
                  AIActionButton(
                    label: 'Action',
                    onPressed: () => _showSnackbar('AI action pressed!'),
                    icon: Icons.bolt,
                  ),
                  AIActionButton(
                    label: 'Cyan Glow',
                    onPressed: () => _showSnackbar('Cyan action pressed!'),
                    icon: Icons.star,
                    glowColor: AppColors.vividCyan,
                  ),
                  AIActionButton(
                    label: 'Indigo Glow',
                    onPressed: () => _showSnackbar('Indigo action pressed!'),
                    icon: Icons.auto_awesome,
                    glowColor: AppColors.deepIndigo,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xxxl),

            // Floating Mic Button
            Text(
              'Floating Microphone Button',
              style: AppTextStyles.headingMedium,
            ),
            const SizedBox(height: AppSpacing.lg),
            Center(
              child: Wrap(
                spacing: AppSpacing.xxxl,
                children: [
                  FloatingMicButton(
                    onPressed: () => _showSnackbar('Mic button tapped!'),
                    onLongPressStart: () => _showSnackbar('Recording started'),
                    onLongPressEnd: () => _showSnackbar('Recording stopped'),
                  ),
                  FloatingMicButton(
                    isActive: true,
                    size: 72,
                    onLongPressStart: () => _showSnackbar('Recording started'),
                    onLongPressEnd: () => _showSnackbar('Recording stopped'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xxxl),

            // Lesson Continue Button
            Text('Lesson Continue Button', style: AppTextStyles.headingMedium),
            const SizedBox(height: AppSpacing.lg),
            LessonContinueButton(
              label: 'Continue Lesson',
              onPressed: () => _showSnackbar('Continue pressed!'),
            ),
            const SizedBox(height: AppSpacing.md),
            LessonContinueButton(
              label: 'With Progress',
              progress: 0.65,
              onPressed: () => _showSnackbar('Continue pressed!'),
            ),
            const SizedBox(height: AppSpacing.md),
            LessonContinueButton(
              label: 'No Arrow',
              showArrow: false,
              onPressed: () => _showSnackbar('Continue pressed!'),
            ),
            const SizedBox(height: AppSpacing.xxxl),
          ],
        ),
      ),
    );
  }

  void _showSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(milliseconds: 800),
        backgroundColor: AppColors.slate800,
      ),
    );
  }
}
