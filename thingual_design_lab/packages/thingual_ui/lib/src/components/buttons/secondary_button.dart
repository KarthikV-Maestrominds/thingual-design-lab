import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_shadows.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_motion.dart';
import '../../core/theme/app_text_styles.dart';

/// Elegant secondary button with subtle styling
class SecondaryButton extends StatefulWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isDisabled;
  final bool fullWidth;
  final IconData? icon;
  final Color? customBorderColor;

  const SecondaryButton({
    super.key,
    required this.label,
    this.onPressed,
    this.isLoading = false,
    this.isDisabled = false,
    this.fullWidth = true,
    this.icon,
    this.customBorderColor,
  });

  @override
  State<SecondaryButton> createState() => _SecondaryButtonState();
}

class _SecondaryButtonState extends State<SecondaryButton> {
  bool _isPressed = false;
  bool _isHovered = false;
  int _pressSeq = 0;
  DateTime? _pressStart;

  @override
  Widget build(BuildContext context) {
    final bool isActive = !widget.isDisabled && !widget.isLoading;
    final double height = 52;
    const double raise = 8;
    final BorderRadius borderRadius = AppRadius.buttonRadius;

    final double hoverScale = _isHovered && !_isPressed ? 1.02 : 1.0;

    return AnimatedScale(
      scale: hoverScale,
      duration: AppMotion.fast,
      curve: Curves.easeInOutCubic,
      child: SizedBox(
        height: height + raise,
        width: widget.fullWidth ? double.infinity : null,
        child: Stack(
          children: [
            Opacity(
              opacity: 0,
              child: Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (widget.icon != null) ...[
                      Icon(
                        widget.icon,
                        size: 20,
                      ),
                      const SizedBox(width: AppSpacing.md),
                    ],
                    Text(
                      widget.label,
                      style: AppTextStyles.labelLarge,
                    ),
                  ],
                ),
              ),
            ),
            // Raised depth layer (fixed)
            Positioned(
              top: raise,
              left: 0,
              right: 0,
              child: Container(
                height: height,
                decoration: BoxDecoration(
                  borderRadius: borderRadius,
                  color: isActive
                      ? (widget.customBorderColor ?? AppColors.borderDefault)
                            .withOpacity(0.4)
                      : AppColors.disabledBg,
                ),
              ),
            ),
            // Main button (animated)
            AnimatedPositioned(
              duration: _isPressed
                  ? AppMotion.buttonPressClickIn
                  : AppMotion.buttonPressPopOut,
              curve: Curves.easeInOutCubic,
              top: _isPressed ? raise : 0,
              left: 0,
              right: 0,
              child: Container(
                height: height,
                decoration: BoxDecoration(
                  color: isActive
                      ? AppColors.slate800.withOpacity(0.5)
                      : AppColors.disabledBg,
                  border: Border.all(
                    color: isActive
                        ? (widget.customBorderColor ?? AppColors.borderDefault)
                        : AppColors.disabled,
                    width: 1,
                  ),
                  borderRadius: borderRadius,
                  boxShadow: isActive ? AppShadows.soft : [],
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: isActive ? widget.onPressed : null,
                    onHover: (value) => setState(() => _isHovered = value),
                    onHighlightChanged: (value) {
                      if (!isActive) return;
                      if (value) {
                        _pressStart = DateTime.now();
                        _pressSeq++;
                        setState(() => _isPressed = true);
                        return;
                      }

                      final int token = ++_pressSeq;
                      final DateTime? start = _pressStart;
                      final Duration minDown = AppMotion.buttonPressClickIn;
                      final Duration elapsed = start == null
                          ? Duration.zero
                          : DateTime.now().difference(start);

                      final Duration remaining = minDown - elapsed;
                      if (remaining > Duration.zero) {
                        Future.delayed(remaining, () {
                          if (!mounted) return;
                          if (_pressSeq != token) return;
                          setState(() => _isPressed = false);
                        });
                      } else {
                        setState(() => _isPressed = false);
                      }
                    },
                    borderRadius: borderRadius,
                    splashColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    child: Center(
                      child: AnimatedOpacity(
                        opacity: widget.isLoading ? 0.0 : 1.0,
                        duration: AppMotion.fast,
                        child: Visibility(
                          visible: !widget.isLoading,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (widget.icon != null) ...[
                                Icon(
                                  widget.icon,
                                  color: isActive
                                      ? AppColors.textPrimary
                                      : AppColors.disabled,
                                  size: 20,
                                ),
                                const SizedBox(width: AppSpacing.md),
                              ],
                              Text(
                                widget.label,
                                style: AppTextStyles.labelLarge.copyWith(
                                  color: isActive
                                      ? AppColors.textPrimary
                                      : AppColors.disabled,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

