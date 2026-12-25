import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import '../theme/shadow_theme.dart';

/// Live animated cybersecurity command-center background.
///
/// Uses a single [AnimationController] passed directly to [CustomPainter.repaint]
/// so frames redraw on the canvas without rebuilding Flutter widgets.
class CyberWallpaper extends StatefulWidget {
  const CyberWallpaper({super.key});

  @override
  State<CyberWallpaper> createState() => _CyberWallpaperState();
}

class _CyberWallpaperState extends State<CyberWallpaper>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 24),
    )..repeat();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    if (disableAnimations && _controller.isAnimating) {
      _controller.stop();
    } else if (!disableAnimations && !_controller.isAnimating) {
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = width < 640;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);

    return RepaintBoundary(
      child: CustomPaint(
        painter: _CyberWallpaperPainter(
          animation: _controller,
          isMobile: isMobile,
          reduceMotion: reduceMotion,
        ),
        isComplex: true,
        willChange: !reduceMotion,
      ),
    );
  }
}

class _CyberNode {
  final double baseX;
  final double baseY;
  final double freqX;
  final double freqY;
  final double phase;
  final double radius;
  final bool isCyan;

  const _CyberNode({
    required this.baseX,
    required this.baseY,
    required this.freqX,
    required this.freqY,
    required this.phase,
    required this.radius,
    required this.isCyan,
  });
}

class _CyberWallpaperPainter extends CustomPainter {
  final Animation<double> animation;
  final bool isMobile;
  final bool reduceMotion;

  static final List<_CyberNode> _nodes = _generateNodes(28);

  _CyberWallpaperPainter({
    required this.animation,
    required this.isMobile,
    required this.reduceMotion,
  }) : super(repaint: animation);

  static List<_CyberNode> _generateNodes(int count) {
    final rng = math.Random(42);
    return List.generate(count, (i) {
      return _CyberNode(
        baseX: rng.nextDouble(),
        baseY: rng.nextDouble(),
        freqX: (rng.nextInt(2) + 1) * (rng.nextBool() ? 1.0 : -1.0),
        freqY: (rng.nextInt(2) + 1) * (rng.nextBool() ? 1.0 : -1.0),
        phase: rng.nextDouble() * 2 * math.pi,
        radius: 1.4 + rng.nextDouble() * 1.8,
        isCyan: i % 3 == 0,
      );
    });
  }

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;

    final t = reduceMotion ? 0.15 : animation.value;
    final twoPiT = t * 2 * math.pi;
    final rect = Offset.zero & size;

    // 1. Deep black base gradient
    final basePaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFF050508),
          Color(0xFF08090D),
          Color(0xFF0B090E),
        ],
      ).createShader(rect);
    canvas.drawRect(rect, basePaint);

    // 2. Subtle ambient crimson light waves (keep background predominantly black)
    final wave1Center = Alignment(
      0.65 + 0.15 * math.cos(twoPiT),
      -0.65 + 0.12 * math.sin(twoPiT),
    );
    final wave2Center = Alignment(
      -0.70 + 0.14 * math.sin(twoPiT),
      0.65 + 0.12 * math.cos(twoPiT),
    );

    canvas.drawRect(
      rect,
      Paint()
        ..shader = RadialGradient(
          center: wave1Center,
          radius: 1.05,
          colors: [
            ShadowTheme.accentDeep.withValues(alpha: isMobile ? 0.12 : 0.18),
            Colors.transparent,
          ],
        ).createShader(rect),
    );

    canvas.drawRect(
      rect,
      Paint()
        ..shader = RadialGradient(
          center: wave2Center,
          radius: 0.95,
          colors: [
            ShadowTheme.accentPrimary.withValues(alpha: isMobile ? 0.05 : 0.08),
            Colors.transparent,
          ],
        ).createShader(rect),
    );

    // 3. Subtle moving grid with depth
    const gridStep = 56.0;
    final driftX = (t * gridStep) % gridStep;
    final driftY = (t * gridStep * 0.5) % gridStep;

    final fineGridPaint = Paint()
      ..color = ShadowTheme.accentPrimary.withValues(alpha: isMobile ? 0.025 : 0.038)
      ..strokeWidth = 0.8;

    for (double x = driftX - gridStep; x < size.width; x += gridStep) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), fineGridPaint);
    }
    for (double y = driftY - gridStep; y < size.height; y += gridStep) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), fineGridPaint);
    }

    // Occasional scanning light sweep (smooth periodic vertical beam)
    if (!reduceMotion) {
      final sweepPhase = (t * 2.0) % 1.0;
      if (sweepPhase < 0.45) {
        final normalized = sweepPhase / 0.45;
        final sweepY = -120 + (size.height + 240) * normalized;
        final sweepRect = Rect.fromLTWH(0, sweepY - 60, size.width, 120);
        canvas.drawRect(
          sweepRect,
          Paint()
            ..shader = LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.transparent,
                ShadowTheme.accentBright.withValues(alpha: isMobile ? 0.03 : 0.055),
                Colors.transparent,
              ],
            ).createShader(sweepRect),
        );
      }
    }

    // 4. Connected particle network (fewer nodes on mobile for performance)
    final activeCount = isMobile ? 14 : _nodes.length;
    final maxConnectDist = isMobile ? 130.0 : 165.0;
    final positions = List<Offset>.generate(activeCount, (i) {
      final n = _nodes[i];
      final dx = 0.045 * math.sin(twoPiT * n.freqX + n.phase);
      final dy = 0.045 * math.cos(twoPiT * n.freqY + n.phase);
      return Offset(
        ((n.baseX + dx) * size.width).clamp(8.0, size.width - 8.0),
        ((n.baseY + dy) * size.height).clamp(8.0, size.height - 8.0),
      );
    });

    final linePaint = Paint()..strokeWidth = 0.9;
    for (int i = 0; i < activeCount; i++) {
      for (int j = i + 1; j < activeCount; j++) {
        final dist = (positions[i] - positions[j]).distance;
        if (dist < maxConnectDist) {
          final strength = 1.0 - (dist / maxConnectDist);
          linePaint.color = ShadowTheme.accentPrimary.withValues(
            alpha: strength * (isMobile ? 0.14 : 0.22),
          );
          canvas.drawLine(positions[i], positions[j], linePaint);
        }
      }
    }

    // 5. Glowing network nodes & floating particles
    final glowPaint = Paint();
    final corePaint = Paint();
    for (int i = 0; i < activeCount; i++) {
      final n = _nodes[i];
      final pos = positions[i];
      final color = n.isCyan ? ShadowTheme.accentBright : ShadowTheme.accentPrimary;

      glowPaint.color = color.withValues(alpha: isMobile ? 0.12 : 0.18);
      canvas.drawCircle(pos, n.radius * 3.0, glowPaint);

      corePaint.color = color.withValues(alpha: isMobile ? 0.45 : 0.65);
      canvas.drawCircle(pos, n.radius, corePaint);
    }

    // 6. Subtle readability vignette
    canvas.drawRect(
      rect,
      Paint()
        ..shader = RadialGradient(
          center: Alignment.center,
          radius: 1.15,
          colors: [
            Colors.transparent,
            const Color(0xFF040406).withValues(alpha: 0.48),
          ],
        ).createShader(rect),
    );
  }

  @override
  bool shouldRepaint(_CyberWallpaperPainter oldDelegate) {
    return oldDelegate.isMobile != isMobile ||
        oldDelegate.reduceMotion != reduceMotion;
  }
}
