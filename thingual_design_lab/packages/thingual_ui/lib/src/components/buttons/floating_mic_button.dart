import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_shadows.dart';
import '../../core/theme/app_motion.dart';

/// Premium floating microphone button with raised-block press feedback
class FloatingMicButton extends StatefulWidget {
  final VoidCallback? onPressed;
  final VoidCallback? onLongPressStart;
  final VoidCallback? onLongPressEnd;
  final bool isActive;
  final bool isDisabled;
  final double size;

  const FloatingMicButton({
    super.key,
    this.onPressed,
    this.onLongPressStart,
    this.onLongPressEnd,
    this.isActive = false,
    this.isDisabled = false,
    this.size = 64,
  });

  @override
  State<FloatingMicButton> createState() => _FloatingMicButtonState();
}

class _FloatingMicButtonState extends State<FloatingMicButton>
    with SingleTickerProviderStateMixin {
  bool _isPressed = false;
  int _pressSeq = 0;
  DateTime? _pressStart;

  late final AnimationController _ringVfxController;

  bool get _isInteractive => !widget.isDisabled;

  void _setPressed(bool value) {
    if (!_isInteractive) return;
    if (!mounted) return;
    if (_isPressed == value) return;
    setState(() => _isPressed = value);
  }

  void _releaseWithMinDownTime() {
    if (!_isInteractive) return;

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
        _setPressed(false);
      });
    } else {
      _setPressed(false);
    }
  }

  void _onLongPressStart() {
    _setPressed(true);
    _ringVfxController.forward(from: 0);
    widget.onLongPressStart?.call();
  }

  void _onLongPressEnd(LongPressEndDetails details) {
    _releaseWithMinDownTime();
    widget.onLongPressEnd?.call();
  }

  @override
  void initState() {
    super.initState();
    _ringVfxController = AnimationController(
      duration: AppMotion.slowest,
      vsync: this,
    );
  }

  @override
  void dispose() {
    _ringVfxController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isActive = _isInteractive && (widget.isActive || _isPressed);
    const double raise = 8;
    final double buttonSize = widget.size;

    final Color surfaceColor = widget.isDisabled
        ? AppColors.disabledBg
        : AppColors.cloud;
    final Color depthColor = widget.isDisabled
        ? AppColors.disabledBg
        : AppColors.slate200; // darker cloud

    return Listener(
      onPointerDown: (_) {
        if (!_isInteractive) return;
        _pressStart = DateTime.now();
        _pressSeq++;
        _setPressed(true);
        _ringVfxController.forward(from: 0);
      },
      onPointerUp: (_) => _releaseWithMinDownTime(),
      onPointerCancel: (_) => _releaseWithMinDownTime(),
      child: GestureDetector(
        onLongPressStart: _isInteractive ? (_) => _onLongPressStart() : null,
        onLongPressEnd: _isInteractive ? _onLongPressEnd : null,
        onTap: _isInteractive ? widget.onPressed : null,
        child: SizedBox(
          width: buttonSize,
          height: buttonSize + raise,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              // Raised depth layer (fixed) - becomes hidden when main layer moves down.
              Positioned(
                top: raise,
                left: 0,
                right: 0,
                child: Container(
                  height: buttonSize,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: depthColor,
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
                  height: buttonSize,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: surfaceColor,
                    border: Border.all(
                      color: widget.isDisabled
                          ? AppColors.borderDefault
                          : AppColors.amber.withOpacity(isActive ? 0.7 : 0.45),
                      width: 2,
                    ),
                    boxShadow: widget.isDisabled || _isPressed
                        ? AppShadows.soft
                        : [
                            ...AppShadows.large,
                            if (isActive) ...AppShadows.glowAmber,
                          ],
                  ),
                  child: Center(
                    child: Icon(
                      Icons.mic,
                      color: widget.isDisabled
                          ? AppColors.disabled
                          : AppColors.amber,
                      size: 28,
                    ),
                  ),
                ),
              ),
              Positioned.fill(
                child: IgnorePointer(
                  child: AnimatedBuilder(
                    animation: _ringVfxController,
                    builder: (context, child) {
                      if (_ringVfxController.isDismissed ||
                          _ringVfxController.isCompleted) {
                        return const SizedBox.shrink();
                      }

                      return CustomPaint(
                        painter: _RingBurstPainter(
                          t: _ringVfxController.value,
                          center: Offset(
                            buttonSize / 2,
                            (buttonSize / 2) + (_isPressed ? raise : 0),
                          ),
                          baseRadius: (buttonSize / 2) + 6,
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
    );
  }
}

class _RingBurstPainter extends CustomPainter {
  final double t;
  final Offset center;
  final double baseRadius;

  _RingBurstPainter({
    required this.t,
    required this.center,
    required this.baseRadius,
  });

  @override
  void paint(Canvas canvas, Size size) {
    const int ringCount = 3;
    const double ringDuration = 0.55;
    const double ringDelayStep = 0.16;

    for (int i = 0; i < ringCount; i++) {
      final double start = i * ringDelayStep;
      final double localT = ((t - start) / ringDuration).clamp(0.0, 1.0);
      if (localT <= 0 || localT >= 1) continue;

      final double eased = Curves.easeOutCubic.transform(localT);
      final double radius = baseRadius + (eased * 30);
      final double alpha = (1 - eased).clamp(0.0, 1.0);

      final Paint paint = Paint()
        ..color = AppColors.amber.withOpacity(alpha * 0.55)
        ..style = PaintingStyle.stroke
        ..strokeWidth = lerpDouble(3.0, 1.0, eased)!;

      canvas.drawCircle(center, radius, paint);
    }
  }

  @override
  bool shouldRepaint(_RingBurstPainter oldDelegate) {
    return oldDelegate.t != t ||
        oldDelegate.center != center ||
        oldDelegate.baseRadius != baseRadius;
  }
}
