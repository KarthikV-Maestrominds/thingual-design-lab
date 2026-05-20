import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_shadows.dart';
import '../../core/theme/app_motion.dart';

/// AI-native action button with intelligent animations
class AIActionButton extends StatefulWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isDisabled;
  final IconData? icon;
  final Color glowColor;

  const AIActionButton({
    super.key,
    required this.label,
    this.onPressed,
    this.isLoading = false,
    this.isDisabled = false,
    this.icon,
    this.glowColor = AppColors.vividCyan,
  });

  @override
  State<AIActionButton> createState() => _AIActionButtonState();
}

class _AIActionButtonState extends State<AIActionButton>
    with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late AnimationController _glowController;
  late Animation<double> _pulseAnimation;
  late Animation<double> _glowAnimation;

  @override
  void initState() {
    super.initState();

    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 0.95, end: 1.05).animate(
      CurvedAnimation(
        parent: _pulseController,
        curve: AppMotion.easeInOutSmooth,
      ),
    );

    _glowController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat(reverse: true);

    _glowAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(parent: _glowController, curve: AppMotion.glowPulse),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _glowController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isActive = !widget.isDisabled && !widget.isLoading;

    return GestureDetector(
      onTapDown: (_) {},
      onTapUp: (_) {
        if (isActive) widget.onPressed?.call();
      },
      onTapCancel: () {},
      child: AnimatedBuilder(
        animation: Listenable.merge([_pulseAnimation, _glowAnimation]),
        builder: (context, child) {
          final scale = _pulseAnimation.value;
          final glowOpacity = isActive ? _glowAnimation.value : 0.0;

          return Transform.scale(
            scale: scale,
            child: Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  if (isActive)
                    BoxShadow(
                      color: widget.glowColor.withOpacity(0.3 * glowOpacity),
                      blurRadius: 24 * glowOpacity,
                      spreadRadius: 4 * glowOpacity,
                    ),
                  if (isActive) ...AppShadows.medium,
                ],
              ),
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      widget.glowColor.withOpacity(0.15),
                      widget.glowColor.withOpacity(0.05),
                    ],
                  ),
                  border: Border.all(
                    color: widget.glowColor.withOpacity(0.3 * glowOpacity),
                    width: 2,
                  ),
                ),
                child: Material(
                  color: Colors.transparent,
                  shape: const CircleBorder(),
                  child: InkWell(
                    onTap: isActive ? widget.onPressed : null,
                    customBorder: const CircleBorder(),
                    splashColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    child: Center(
                      child: AnimatedOpacity(
                        opacity: widget.isLoading ? 0.0 : 1.0,
                        duration: AppMotion.fast,
                        child: Visibility(
                          visible: !widget.isLoading,
                          child: Icon(
                            widget.icon ?? Icons.star,
                            color: isActive
                                ? widget.glowColor
                                : AppColors.disabled,
                            size: 24,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
