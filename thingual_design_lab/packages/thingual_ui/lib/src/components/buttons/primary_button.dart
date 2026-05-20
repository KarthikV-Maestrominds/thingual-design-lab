import 'dart:math';
import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_gradients.dart';
import '../../core/theme/app_shadows.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_motion.dart';
import '../../core/theme/app_text_styles.dart';

/// Premium primary CTA button with gradient and glow
class PrimaryButton extends StatefulWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isDisabled;
  final bool fullWidth;
  final IconData? icon;
  final double? customHeight;
  final double? width;

  const PrimaryButton({
    super.key,
    required this.label,
    this.onPressed,
    this.isLoading = false,
    this.isDisabled = false,
    this.fullWidth = true,
    this.icon,
    this.customHeight,
    this.width,
  });

  @override
  State<PrimaryButton> createState() => _PrimaryButtonState();
}

class _PrimaryButtonState extends State<PrimaryButton>
    with SingleTickerProviderStateMixin {
  bool _isPressed = false;
  bool _isHovered = false;
  int _pressSeq = 0;
  DateTime? _pressStart;

  late final AnimationController _sparkleController;
  List<_SparkleSpec> _sparkles = const [];

  @override
  void initState() {
    super.initState();
    _sparkleController = AnimationController(
      duration: AppMotion.slowest,
      vsync: this,
    );
  }

  @override
  void dispose() {
    _sparkleController.dispose();
    super.dispose();
  }

  void _triggerSparkles() {
    final random = Random(DateTime.now().microsecondsSinceEpoch);
    _sparkles = List.generate(18, (_) {
      final side = random.nextInt(4);
      final edgeT = random.nextDouble();
      final size = 4 + random.nextDouble() * 10;
      final driftX = (random.nextDouble() * 2 - 1) * 26;
      final rise = 18 + random.nextDouble() * 36;
      final delay = random.nextDouble() * 0.22;
      final spin = (random.nextDouble() * 2 - 1) * 1.6;
      return _SparkleSpec(
        side: side,
        edgeT: edgeT,
        size: size,
        driftX: driftX,
        rise: rise,
        delay: delay,
        spin: spin,
      );
    });

    _sparkleController.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    final bool isActive = !widget.isDisabled && !widget.isLoading;
    final double height = widget.customHeight ?? 56;
    const double raise = 8;
    const BorderRadius borderRadius = BorderRadius.all(Radius.circular(8));

    final double hoverScale = _isHovered && !_isPressed ? 1.02 : 1.0;

    return AnimatedScale(
      scale: hoverScale,
      duration: AppMotion.fast,
      curve: Curves.easeInOutCubic,
      child: SizedBox(
        height: height + raise,
        width: widget.fullWidth ? double.infinity : widget.width,
        child: Stack(
          clipBehavior: Clip.none,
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
                  borderRadius: borderRadius,
                  gradient: isActive ? AppGradients.primaryCta : null,
                  color: !isActive ? AppColors.disabledBg : null,
                  boxShadow: isActive && !_isPressed
                      ? [...AppShadows.medium, ...AppShadows.glowIndigo]
                      : AppShadows.soft,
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
                        _triggerSparkles();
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
                                  color: AppColors.cloud,
                                  size: 20,
                                ),
                                const SizedBox(width: AppSpacing.md),
                              ],
                              Text(
                                widget.label,
                                style: AppTextStyles.labelLarge.copyWith(
                                  color: isActive
                                      ? AppColors.cloud
                                      : AppColors.disabled,
                                  fontWeight: FontWeight.w600,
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
            Positioned.fill(
              child: IgnorePointer(
                child: AnimatedBuilder(
                  animation: _sparkleController,
                  builder: (context, child) {
                    if (_sparkleController.isDismissed ||
                        _sparkleController.isCompleted) {
                      return const SizedBox.shrink();
                    }

                    return CustomPaint(
                      painter: _SparkleBurstPainter(
                        t: _sparkleController.value,
                        sparkles: _sparkles,
                        buttonTop: _isPressed ? raise : 0,
                        buttonHeight: height,
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SparkleBurstPainter extends CustomPainter {
  final double t;
  final List<_SparkleSpec> sparkles;
  final double buttonTop;
  final double buttonHeight;

  _SparkleBurstPainter({
    required this.t,
    required this.sparkles,
    required this.buttonTop,
    required this.buttonHeight,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (size.width.isInfinite || size.height.isInfinite) return;

    final Rect buttonRect = Rect.fromLTWH(
      0,
      buttonTop,
      size.width,
      buttonHeight,
    );

    for (final s in sparkles) {
      final double localT = ((t - s.delay) / (1 - s.delay)).clamp(0.0, 1.0);
      if (localT <= 0) continue;

      final double eased = Curves.easeOutCubic.transform(localT);
      final double alpha = (1 - eased).clamp(0.0, 1.0);

      final Offset start = _perimeterPoint(s.side, s.edgeT, buttonRect);
      final Offset pos =
          start +
          _perimeterNormal(s.side) * lerpDouble(2, 8, eased)! +
          Offset(s.driftX * eased, -s.rise * eased);

      final Paint paint = Paint()
        ..color = AppColors.amber.withOpacity(alpha * 0.9)
        ..style = PaintingStyle.fill;

      canvas.save();
      canvas.translate(pos.dx, pos.dy);
      canvas.rotate((localT * s.spin) + (s.edgeT * 0.6));
      canvas.drawPath(_sparklePath(s.size), paint);
      canvas.restore();
    }
  }

  Offset _perimeterPoint(int side, double edgeT, Rect rect) {
    switch (side) {
      case 0:
        return Offset(rect.left + (rect.width * edgeT), rect.top);
      case 1:
        return Offset(rect.right, rect.top + (rect.height * edgeT));
      case 2:
        return Offset(rect.left + (rect.width * edgeT), rect.bottom);
      default:
        return Offset(rect.left, rect.top + (rect.height * edgeT));
    }
  }

  Offset _perimeterNormal(int side) {
    switch (side) {
      case 0:
        return const Offset(0, -1);
      case 1:
        return const Offset(1, 0);
      case 2:
        return const Offset(0, 1);
      default:
        return const Offset(-1, 0);
    }
  }

  Path _sparklePath(double size) {
    final double s = size;
    final Path p = Path();
    p.moveTo(0, -s);
    p.lineTo(s * 0.45, -s * 0.2);
    p.lineTo(s, 0);
    p.lineTo(s * 0.45, s * 0.2);
    p.lineTo(0, s);
    p.lineTo(-s * 0.45, s * 0.2);
    p.lineTo(-s, 0);
    p.lineTo(-s * 0.45, -s * 0.2);
    p.close();
    return p;
  }

  @override
  bool shouldRepaint(_SparkleBurstPainter oldDelegate) {
    return oldDelegate.t != t || oldDelegate.sparkles != sparkles;
  }
}

class _SparkleSpec {
  final int side;
  final double edgeT;
  final double size;
  final double driftX;
  final double rise;
  final double delay;
  final double spin;

  _SparkleSpec({
    required this.side,
    required this.edgeT,
    required this.size,
    required this.driftX,
    required this.rise,
    required this.delay,
    required this.spin,
  });
}



