import 'dart:math';
import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_gradients.dart';
import '../../core/theme/app_shadows.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_motion.dart';
import '../../core/theme/app_text_styles.dart';

/// Lesson progression button - encourages progression
class LessonContinueButton extends StatefulWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isDisabled;
  final double? progress;
  final bool showArrow;
  final double width;

  const LessonContinueButton({
    super.key,
    required this.label,
    this.onPressed,
    this.isLoading = false,
    this.isDisabled = false,
    this.progress,
    this.showArrow = true,
    this.width = double.infinity,
  });

  @override
  State<LessonContinueButton> createState() => _LessonContinueButtonState();
}

class _LessonContinueButtonState extends State<LessonContinueButton>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _scaleAnimation;
  bool _isHovered = false;
  bool _isPressed = false;
  int _pressSeq = 0;
  DateTime? _pressStart;

  late final AnimationController _bubbleVfxController;
  List<_BubbleSpec> _bubbles = const [];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(duration: AppMotion.normal, vsync: this);
    _bubbleVfxController = AnimationController(
      duration: AppMotion.slowest,
      vsync: this,
    );

    _slideAnimation =
        Tween<Offset>(begin: Offset.zero, end: const Offset(0.08, 0)).animate(
          CurvedAnimation(parent: _controller, curve: AppMotion.easeOutSmooth),
        );

    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.02).animate(
      CurvedAnimation(parent: _controller, curve: AppMotion.easeInOutSmooth),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _bubbleVfxController.dispose();
    super.dispose();
  }

  void _triggerBubbles() {
    final random = Random(DateTime.now().microsecondsSinceEpoch);
    _bubbles = List.generate(14, (_) {
      final edgeT = random.nextDouble();
      final side = random.nextInt(4);
      final driftX = (random.nextDouble() * 2 - 1) * 26;
      final rise = 30 + random.nextDouble() * 34;
      final radius = 4 + random.nextDouble() * 6;
      final delay = random.nextDouble() * 0.25;
      return _BubbleSpec(
        side: side,
        edgeT: edgeT,
        driftX: driftX,
        rise: rise,
        radius: radius,
        delay: delay,
      );
    });

    _bubbleVfxController.forward(from: 0);
  }

  void _onEnter() {
    setState(() => _isHovered = true);
    _controller.forward();
  }

  void _onExit() {
    setState(() => _isHovered = false);
    _controller.reverse();
  }

  @override
  Widget build(BuildContext context) {
    final bool isActive = !widget.isDisabled && !widget.isLoading;
    const double height = 54;
    const double raise = 8;
    final BorderRadius borderRadius = AppRadius.buttonRadius;

    return MouseRegion(
      onEnter: isActive ? (_) => _onEnter() : null,
      onExit: isActive ? (_) => _onExit() : null,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: SlideTransition(
          position: _slideAnimation,
          child: SizedBox(
            width: widget.width,
            height: height + raise,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Opacity(
                  opacity: 0,
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.lg,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            widget.label,
                            style: AppTextStyles.labelLarge,
                          ),
                          if (widget.showArrow) ...[
                            const SizedBox(width: AppSpacing.md),
                            const Icon(
                              Icons.arrow_forward_rounded,
                              size: 18,
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
                // Raised depth layer (fixed) - becomes hidden when main layer moves down.
                Positioned(
                  top: raise,
                  left: 0,
                  right: 0,
                  child: Container(
                    height: height,
                    decoration: BoxDecoration(
                      borderRadius: borderRadius,
                      gradient: isActive
                          ? LinearGradient(
                              begin: AppGradients.primaryCta.begin,
                              end: AppGradients.primaryCta.end,
                              colors: AppGradients.primaryCta.colors
                                  .map(
                                    (color) =>
                                        Color.lerp(color, Colors.black, 0.25)!,
                                  )
                                  .toList(),
                            )
                          : null,
                      color: !isActive ? AppColors.disabledBg : null,
                    ),
                  ),
                ),
                // Main button (animated) - slides down to fully cover the raised layer while pressed.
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
                      gradient: isActive ? AppGradients.primaryCta : null,
                      color: !isActive ? AppColors.disabledBg : null,
                      borderRadius: borderRadius,
                      boxShadow: isActive && !_isPressed
                          ? [...AppShadows.medium, ...AppShadows.glowIndigo]
                          : AppShadows.soft,
                    ),
                    child: Stack(
                      children: [
                        if (widget.progress != null && widget.progress! > 0)
                          Positioned.fill(
                            child: FractionallySizedBox(
                              alignment: Alignment.centerLeft,
                              widthFactor: (widget.progress ?? 0).clamp(
                                0.0,
                                1.0,
                              ),
                              child: Container(
                                height: height,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.centerLeft,
                                    end: Alignment.centerRight,
                                    colors: [
                                      AppColors.vividCyan.withOpacity(0.3),
                                      AppColors.vividCyan.withOpacity(0.1),
                                    ],
                                  ),
                                  borderRadius: borderRadius,
                                ),
                              ),
                            ),
                          ),
                        Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: isActive ? widget.onPressed : null,
                            onHighlightChanged: (value) {
                              if (!isActive) return;
                              if (value) {
                                _pressStart = DateTime.now();
                                _pressSeq++;
                                setState(() => _isPressed = true);
                                _triggerBubbles();
                                return;
                              }

                              final int token = ++_pressSeq;
                              final DateTime? start = _pressStart;
                              final Duration minDown =
                                  AppMotion.buttonPressClickIn;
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
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: AppSpacing.lg,
                                ),
                                child: AnimatedOpacity(
                                  opacity: widget.isLoading ? 0.0 : 1.0,
                                  duration: AppMotion.fast,
                                  child: Visibility(
                                    visible: !widget.isLoading,
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          widget.label,
                                          style: AppTextStyles.labelLarge
                                              .copyWith(
                                                color: isActive
                                                    ? AppColors.cloud
                                                    : AppColors.disabled,
                                                fontWeight: FontWeight.w600,
                                              ),
                                        ),
                                        if (widget.showArrow) ...[
                                          const SizedBox(width: AppSpacing.md),
                                          AnimatedSlide(
                                            offset: _isHovered
                                                ? const Offset(0.2, 0)
                                                : Offset.zero,
                                            duration: AppMotion.normal,
                                            child: Icon(
                                              Icons.arrow_forward_rounded,
                                              color: isActive
                                                  ? AppColors.cloud
                                                  : AppColors.disabled,
                                              size: 18,
                                            ),
                                          ),
                                        ],
                                      ],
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
                ),
                Positioned.fill(
                  child: IgnorePointer(
                    child: AnimatedBuilder(
                      animation: _bubbleVfxController,
                      builder: (context, child) {
                        if (_bubbleVfxController.isDismissed ||
                            _bubbleVfxController.isCompleted) {
                          return const SizedBox.shrink();
                        }

                        return CustomPaint(
                          painter: _BubbleBurstPainter(
                            t: _bubbleVfxController.value,
                            bubbles: _bubbles,
                            topOffset: _isPressed ? raise : 0,
                            height: height,
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _BubbleBurstPainter extends CustomPainter {
  final double t;
  final List<_BubbleSpec> bubbles;
  final double topOffset;
  final double height;

  _BubbleBurstPainter({
    required this.t,
    required this.bubbles,
    required this.topOffset,
    required this.height,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final Rect rect = Rect.fromLTWH(0, topOffset, size.width, height);

    for (final b in bubbles) {
      final double localT = ((t - b.delay) / (1 - b.delay)).clamp(0.0, 1.0);
      if (localT <= 0) continue;

      final double eased = Curves.easeOutCubic.transform(localT);
      final double alpha = (1 - eased).clamp(0.0, 1.0);
      final double r = lerpDouble(b.radius, b.radius * 0.85, eased)!;

      final Offset start = _bubbleStartPoint(b, rect);
      final Offset pos =
          start +
          Offset(b.driftX * eased, -b.rise * eased) +
          Offset(0, sin((eased * 2 * pi) + b.edgeT) * 4);

      canvas.drawCircle(
        pos,
        r,
        Paint()
          ..color = AppColors.cloud.withOpacity(0.18 * alpha)
          ..style = PaintingStyle.fill,
      );

      canvas.drawCircle(
        pos,
        r,
        Paint()
          ..color = AppColors.cloud.withOpacity(0.45 * alpha)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5,
      );

      canvas.drawCircle(
        pos + const Offset(-2, -2),
        max(1.0, r * 0.25),
        Paint()..color = AppColors.cloud.withOpacity(0.35 * alpha),
      );
    }
  }

  Offset _bubbleStartPoint(_BubbleSpec b, Rect rect) {
    switch (b.side) {
      case 0:
        return Offset(rect.left + (rect.width * b.edgeT), rect.top);
      case 1:
        return Offset(rect.right, rect.top + (rect.height * b.edgeT));
      case 2:
        return Offset(rect.left + (rect.width * b.edgeT), rect.bottom);
      default:
        return Offset(rect.left, rect.top + (rect.height * b.edgeT));
    }
  }

  @override
  bool shouldRepaint(_BubbleBurstPainter oldDelegate) {
    return oldDelegate.t != t || oldDelegate.bubbles != bubbles;
  }
}

class _BubbleSpec {
  final int side;
  final double edgeT;
  final double driftX;
  final double rise;
  final double radius;
  final double delay;

  _BubbleSpec({
    required this.side,
    required this.edgeT,
    required this.driftX,
    required this.rise,
    required this.radius,
    required this.delay,
  });
}

