import 'dart:math';
import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';
import '../../components/buttons/index.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_motion.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';

class VfxShowcaseScreen extends StatelessWidget {
  const VfxShowcaseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('VFX', style: AppTextStyles.displaySmall),
            const SizedBox(height: AppSpacing.md),
            Text(
              'Tap a button to emit a localized effect.',
              style: AppTextStyles.bodyLargeSecondary,
            ),
            const SizedBox(height: AppSpacing.xxxl),
            _VfxDemoButton(label: 'Gold Sparkle', effect: _VfxEffect.sparkles),
            const SizedBox(height: AppSpacing.xl),
            _VfxDemoButton(label: 'Amber Rings', effect: _VfxEffect.rings),
            const SizedBox(height: AppSpacing.xl),
            _VfxDemoButton(label: 'Bubbles', effect: _VfxEffect.bubbles),
          ],
        ),
      ),
    );
  }
}

enum _VfxEffect { sparkles, rings, bubbles }

class _VfxDemoButton extends StatefulWidget {
  final String label;
  final _VfxEffect effect;

  const _VfxDemoButton({required this.label, required this.effect});

  @override
  State<_VfxDemoButton> createState() => _VfxDemoButtonState();
}

class _VfxDemoButtonState extends State<_VfxDemoButton>
    with SingleTickerProviderStateMixin {
  static const double _buttonWidth = 320;
  static const double _buttonHeight = 60;
  static const double _effectPadding = 44;

  late final AnimationController _controller;
  late final List<_SparkleSpec> _sparkles;
  late final List<_BubbleSpec> _bubbles;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(duration: AppMotion.slowest, vsync: this);

    final random = Random(widget.label.hashCode);
    _sparkles = List.generate(16, (i) {
      final side = random.nextInt(4);
      final edgeT = random.nextDouble();
      final size = 4 + random.nextDouble() * 10;
      final driftX = (random.nextDouble() * 2 - 1) * 26;
      final rise = 22 + random.nextDouble() * 48;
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

    _bubbles = List.generate(14, (i) {
      final edgeT = random.nextDouble();
      final side = random.nextInt(4);
      final driftX = (random.nextDouble() * 2 - 1) * 26;
      final rise = 38 + random.nextDouble() * 30;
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
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _play() {
    _controller.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    final Size vfxSize = const Size(
      _buttonWidth + (_effectPadding * 2),
      _buttonHeight + (_effectPadding * 2),
    );

    final Rect buttonRect = Rect.fromCenter(
      center: Offset(vfxSize.width / 2, vfxSize.height / 2),
      width: _buttonWidth,
      height: _buttonHeight,
    );

    return SizedBox(
      width: vfxSize.width,
      height: vfxSize.height,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: _effectPadding,
            top: _effectPadding,
            child: SizedBox(
              width: _buttonWidth,
              child: Listener(
                onPointerDown: (_) => _play(),
                child: SecondaryButton(label: widget.label, onPressed: () {}),
              ),
            ),
          ),
          Positioned.fill(
            child: IgnorePointer(
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  if (_controller.isDismissed || _controller.isCompleted) {
                    return const SizedBox.shrink();
                  }

                  return CustomPaint(
                    painter: _VfxPainter(
                      t: _controller.value,
                      effect: widget.effect,
                      buttonRect: buttonRect,
                      sparkles: _sparkles,
                      bubbles: _bubbles,
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _VfxPainter extends CustomPainter {
  final double t;
  final _VfxEffect effect;
  final Rect buttonRect;
  final List<_SparkleSpec> sparkles;
  final List<_BubbleSpec> bubbles;

  _VfxPainter({
    required this.t,
    required this.effect,
    required this.buttonRect,
    required this.sparkles,
    required this.bubbles,
  });

  @override
  void paint(Canvas canvas, Size size) {
    switch (effect) {
      case _VfxEffect.sparkles:
        _paintSparkles(canvas, size);
        return;
      case _VfxEffect.rings:
        _paintRings(canvas, size);
        return;
      case _VfxEffect.bubbles:
        _paintBubbles(canvas, size);
        return;
    }
  }

  void _paintSparkles(Canvas canvas, Size size) {
    for (final s in sparkles) {
      final double localT = ((t - s.delay) / (1 - s.delay)).clamp(0.0, 1.0);
      if (localT <= 0) continue;

      final double eased = _easeOut(localT);
      final double alpha = (1 - eased).clamp(0.0, 1.0);

      final Offset start = _perimeterPoint(s.side, s.edgeT, buttonRect);
      final Offset pos =
          start +
          _perimeterNormal(s.side) * lerpDouble(2, 8, eased)! +
          Offset(s.driftX * eased, -s.rise * eased);

      final Path sparklePath = _sparklePath(s.size);
      final Paint paint = Paint()
        ..color = AppColors.amber.withOpacity(alpha * 0.9)
        ..style = PaintingStyle.fill;

      canvas.save();
      canvas.translate(pos.dx, pos.dy);
      canvas.rotate((localT * s.spin) + (s.edgeT * 0.6));
      canvas.drawPath(sparklePath, paint);
      canvas.restore();
    }
  }

  void _paintRings(Canvas canvas, Size size) {
    final Offset center = buttonRect.center;
    final double base = (buttonRect.shortestSide / 2) + 6;

    const int ringCount = 3;
    const double ringDuration = 0.55;
    const double ringDelayStep = 0.16;

    for (int i = 0; i < ringCount; i++) {
      final double start = i * ringDelayStep;
      final double localT = ((t - start) / ringDuration).clamp(0.0, 1.0);
      if (localT <= 0 || localT >= 1) continue;

      final double eased = _easeOut(localT);
      final double radius = base + (eased * 30);
      final double alpha = (1 - eased).clamp(0.0, 1.0);

      final Paint paint = Paint()
        ..color = AppColors.amber.withOpacity(alpha * 0.55)
        ..style = PaintingStyle.stroke
        ..strokeWidth = lerpDouble(3.0, 1.0, eased)!;

      canvas.drawCircle(center, radius, paint);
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

  void _paintBubbles(Canvas canvas, Size size) {
    for (final b in bubbles) {
      final double localT = ((t - b.delay) / (1 - b.delay)).clamp(0.0, 1.0);
      if (localT <= 0) continue;

      final double alpha = (1 - _easeOut(localT)).clamp(0.0, 1.0);
      final double r = lerpDouble(b.radius, b.radius * 0.85, localT)!;

      final Offset start = _bubbleStartPoint(b, buttonRect);
      final Offset pos =
          start +
          Offset(b.driftX * localT, -b.rise * _easeOut(localT)) +
          Offset(0, sin((localT * 2 * pi) + b.edgeT) * 4);

      final Paint stroke = Paint()
        ..color = AppColors.cloud.withOpacity(0.45 * alpha)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5;

      canvas.drawCircle(
        pos,
        r,
        Paint()
          ..color = AppColors.cloud.withOpacity(0.18 * alpha)
          ..style = PaintingStyle.fill,
      );
      canvas.drawCircle(pos, r, stroke);

      // subtle specular dot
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

  double _easeOut(double x) {
    return Curves.easeOutCubic.transform(x.clamp(0.0, 1.0));
  }

  @override
  bool shouldRepaint(_VfxPainter oldDelegate) {
    return oldDelegate.t != t || oldDelegate.effect != effect;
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
