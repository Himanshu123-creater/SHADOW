import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import '../models/shadow_models.dart';
import '../theme/shadow_theme.dart';

class ShadowBrandMark extends StatelessWidget {
  final bool compact;

  const ShadowBrandMark({super.key, this.compact = false});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: EdgeInsets.all(compact ? 8 : 11),
          decoration: BoxDecoration(
            gradient: ShadowTheme.accentGradient,
            borderRadius: BorderRadius.circular(compact ? 11 : 14),
            boxShadow: [
              BoxShadow(
                color: ShadowTheme.accentBright.withValues(alpha: 0.30),
                blurRadius: 18,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Icon(
            Icons.shield_moon_rounded,
            color: ShadowTheme.textPrimary,
            size: compact ? 21 : 25,
          ),
        ),
        const SizedBox(width: 12),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'SHADOW',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: compact ? 18 : 21,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 3.0,
                  color: ShadowTheme.textPrimary,
                ),
              ),
              const Text(
                'DIGITAL FRAUD INTELLIGENCE',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.5,
                  color: ShadowTheme.accentBright,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class DemoModeBadge extends StatelessWidget {
  final String? customText;
  final Color? dotColor;

  const DemoModeBadge({super.key, this.customText, this.dotColor});

  @override
  Widget build(BuildContext context) {
    final activeDot = dotColor ?? ShadowTheme.accentBright;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
      decoration: BoxDecoration(
        color: ShadowTheme.accentPrimary.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: ShadowTheme.accentPrimary.withValues(alpha: 0.38),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 7,
            height: 7,
            decoration: BoxDecoration(
              color: activeDot,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: activeDot.withValues(alpha: 0.6),
                  blurRadius: 6,
                ),
              ],
            ),
          ),
          const SizedBox(width: 7),
          Flexible(
            child: Text(
              customText ?? 'SERVERPOD + GEMINI AI',
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.9,
                color: ShadowTheme.accentBright,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class RiskBadge extends StatelessWidget {
  final RiskLevel level;

  const RiskBadge({super.key, required this.level});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: level.color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: level.color.withValues(alpha: 0.55)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(level.icon, size: 14, color: level.color),
          const SizedBox(width: 6),
          Text(
            level.label,
            style: TextStyle(
              color: level.color,
              fontSize: 11,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.8,
            ),
          ),
        ],
      ),
    );
  }
}

class ShadowCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;
  final Gradient? gradient;
  final Color? borderColor;
  final bool glow;

  const ShadowCard({
    super.key,
    required this.child,
    this.padding,
    this.onTap,
    this.gradient,
    this.borderColor,
    this.glow = false,
  });

  @override
  Widget build(BuildContext context) {
    final decoration = BoxDecoration(
      gradient: gradient ?? ShadowTheme.glassGradient,
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: borderColor ?? ShadowTheme.borderSubtle),
      boxShadow: [
        BoxShadow(
          color: glow
              ? ShadowTheme.accentPrimary.withValues(alpha: 0.12)
              : Colors.black.withValues(alpha: 0.28),
          blurRadius: glow ? 24 : 16,
          offset: const Offset(0, 6),
        ),
      ],
    );

    if (onTap == null) {
      return Container(
        padding: padding ?? const EdgeInsets.all(20),
        decoration: decoration,
        child: child,
      );
    }

    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        hoverColor: ShadowTheme.accentPrimary.withValues(alpha: 0.08),
        splashColor: ShadowTheme.accentPrimary.withValues(alpha: 0.14),
        child: Ink(
          padding: padding ?? const EdgeInsets.all(20),
          decoration: decoration,
          child: child,
        ),
      ),
    );
  }
}

/// Animated multi-ring radar sweep & pulse indicator displayed while Gemini AI processes input.
class CyberRadarScanner extends StatefulWidget {
  final String statusLabel;
  final String subLabel;

  const CyberRadarScanner({
    super.key,
    required this.statusLabel,
    required this.subLabel,
  });

  @override
  State<CyberRadarScanner> createState() => _CyberRadarScannerState();
}

class _CyberRadarScannerState extends State<CyberRadarScanner>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    )..repeat();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final reduce = MediaQuery.disableAnimationsOf(context);
    if (reduce && _controller.isAnimating) {
      _controller.stop();
    } else if (!reduce && !_controller.isAnimating) {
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
    return ShadowCard(
      glow: true,
      borderColor: ShadowTheme.accentBright.withValues(alpha: 0.50),
      gradient: ShadowTheme.heroGradient,
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 24),
      child: Row(
        children: [
          SizedBox(
            width: 92,
            height: 92,
            child: CustomPaint(
              painter: _RadarPainter(animation: _controller),
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: ShadowTheme.accentBright,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        widget.statusLabel,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.7,
                          color: ShadowTheme.accentBright,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  widget.subLabel,
                  style: const TextStyle(
                    fontSize: 13,
                    color: ShadowTheme.textSecondary,
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: const LinearProgressIndicator(
                    minHeight: 4,
                    backgroundColor: ShadowTheme.bgDeep,
                    valueColor:
                        AlwaysStoppedAnimation<Color>(ShadowTheme.accentBright),
                  ),
                ),
                const SizedBox(height: 10),
                const Wrap(
                  spacing: 12,
                  runSpacing: 4,
                  children: [
                    _ScanStageTag(label: '1. Validate'),
                    _ScanStageTag(label: '2. Gemini AI'),
                    _ScanStageTag(label: '3. PostgreSQL'),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ScanStageTag extends StatelessWidget {
  final String label;

  const _ScanStageTag({required this.label});

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: const TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w700,
        color: ShadowTheme.textMuted,
        letterSpacing: 0.4,
      ),
    );
  }
}

class _RadarPainter extends CustomPainter {
  final Animation<double> animation;

  _RadarPainter({required this.animation}) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final progress = animation.value;
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 3;

    // Concentric rings
    final ringPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0
      ..color = ShadowTheme.accentPrimary.withValues(alpha: 0.28);

    for (final factor in [0.33, 0.66, 1.0]) {
      canvas.drawCircle(center, radius * factor, ringPaint);
    }

    // Pulsing shockwave ring
    final pulseRadius = radius * progress;
    final pulsePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..color = ShadowTheme.accentBright.withValues(alpha: (1.0 - progress) * 0.55);
    canvas.drawCircle(center, pulseRadius, pulsePaint);

    // Crosshairs
    canvas.drawLine(
      Offset(center.dx - radius, center.dy),
      Offset(center.dx + radius, center.dy),
      ringPaint,
    );
    canvas.drawLine(
      Offset(center.dx, center.dy - radius),
      Offset(center.dx, center.dy + radius),
      ringPaint,
    );

    // Sweeping radar cone
    final angle = progress * 2 * math.pi;
    final sweepPaint = Paint()
      ..shader = SweepGradient(
        startAngle: 0,
        endAngle: math.pi * 0.65,
        transform: GradientRotation(angle),
        colors: [
          ShadowTheme.accentBright.withValues(alpha: 0.0),
          ShadowTheme.accentBright.withValues(alpha: 0.52),
        ],
      ).createShader(Rect.fromCircle(center: center, radius: radius));

    canvas.drawCircle(center, radius, sweepPaint);

    // Leading edge beam
    final beamEnd = Offset(
      center.dx + radius * math.cos(angle + math.pi * 0.65),
      center.dy + radius * math.sin(angle + math.pi * 0.65),
    );
    canvas.drawLine(
      center,
      beamEnd,
      Paint()
        ..color = ShadowTheme.accentBright.withValues(alpha: 0.85)
        ..strokeWidth = 1.6,
    );

    // Simulated detection blips
    final blipAlpha = (0.35 + 0.45 * math.sin(progress * 2 * math.pi)).clamp(0.15, 0.85);
    canvas.drawCircle(
      Offset(center.dx + radius * 0.45, center.dy - radius * 0.30),
      2.6,
      Paint()..color = ShadowTheme.accentBright.withValues(alpha: blipAlpha),
    );
    canvas.drawCircle(
      Offset(center.dx - radius * 0.35, center.dy + radius * 0.42),
      2.2,
      Paint()..color = ShadowTheme.accentPrimary.withValues(alpha: blipAlpha),
    );

    // Center core dot
    canvas.drawCircle(
      center,
      3.5,
      Paint()..color = ShadowTheme.accentBright,
    );
  }

  @override
  bool shouldRepaint(_RadarPainter oldDelegate) => false;
}

/// Visualizes actual PostgreSQL scan distribution by risk level.
class ScanActivityChart extends StatelessWidget {
  final int highCount;
  final int mediumCount;
  final int lowCount;
  final int messageCount;
  final int linkCount;
  final int totalCount;

  const ScanActivityChart({
    super.key,
    required this.highCount,
    required this.mediumCount,
    required this.lowCount,
    required this.messageCount,
    required this.linkCount,
    required this.totalCount,
  });

  @override
  Widget build(BuildContext context) {
    final maxVal = [highCount, mediumCount, lowCount, 1].reduce(math.max);

    return ShadowCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'RISK DISTRIBUTION & TELEMETRY',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.4,
                        color: ShadowTheme.textSecondary,
                      ),
                    ),
                    SizedBox(height: 3),
                    Text(
                      'Exact counts queried from PostgreSQL scam_scan_record',
                      style: TextStyle(
                        fontSize: 12,
                        color: ShadowTheme.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: ShadowTheme.bgDeep,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: ShadowTheme.borderSubtle),
                ),
                child: Text(
                  '$totalCount Total',
                  style: const TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: ShadowTheme.accentBright,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          _ChartBarRow(
            label: 'HIGH RISK',
            count: highCount,
            maxCount: maxVal,
            color: ShadowTheme.riskHigh,
          ),
          const SizedBox(height: 12),
          _ChartBarRow(
            label: 'MEDIUM RISK',
            count: mediumCount,
            maxCount: maxVal,
            color: ShadowTheme.riskMedium,
          ),
          const SizedBox(height: 12),
          _ChartBarRow(
            label: 'LOW RISK',
            count: lowCount,
            maxCount: maxVal,
            color: ShadowTheme.riskLow,
          ),
          const SizedBox(height: 18),
          const Divider(height: 1),
          const SizedBox(height: 14),
          Wrap(
            spacing: 16,
            runSpacing: 8,
            children: [
              _MiniChannelStat(
                icon: Icons.sms_failed_outlined,
                label: 'Message Scans',
                value: '$messageCount',
              ),
              _MiniChannelStat(
                icon: Icons.link_rounded,
                label: 'Link Inspections',
                value: '$linkCount',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ChartBarRow extends StatelessWidget {
  final String label;
  final int count;
  final int maxCount;
  final Color color;

  const _ChartBarRow({
    required this.label,
    required this.count,
    required this.maxCount,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final ratio = maxCount == 0 ? 0.0 : (count / maxCount).clamp(0.0, 1.0);
    return Row(
      children: [
        SizedBox(
          width: 96,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.7,
              color: color,
            ),
          ),
        ),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: ratio),
              duration: const Duration(milliseconds: 500),
              curve: Curves.easeOutCubic,
              builder: (context, val, _) {
                return LinearProgressIndicator(
                  value: val,
                  minHeight: 10,
                  backgroundColor: ShadowTheme.bgDeep,
                  valueColor: AlwaysStoppedAnimation<Color>(color),
                );
              },
            ),
          ),
        ),
        const SizedBox(width: 12),
        SizedBox(
          width: 28,
          child: Text(
            '$count',
            textAlign: TextAlign.right,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w800,
              color: ShadowTheme.textPrimary,
            ),
          ),
        ),
      ],
    );
  }
}

class _MiniChannelStat extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _MiniChannelStat({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 15, color: ShadowTheme.accentBright),
        const SizedBox(width: 6),
        Text(
          '$label: ',
          style: const TextStyle(
            fontSize: 12,
            color: ShadowTheme.textSecondary,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w800,
            color: ShadowTheme.textPrimary,
          ),
        ),
      ],
    );
  }
}

class ErrorBannerCard extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;

  const ErrorBannerCard({
    super.key,
    required this.message,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return ShadowCard(
      borderColor: ShadowTheme.riskHigh.withValues(alpha: 0.55),
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          ShadowTheme.riskHigh.withValues(alpha: 0.14),
          ShadowTheme.bgCard,
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.error_outline_rounded,
            color: ShadowTheme.riskHigh,
            size: 22,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Analysis Could Not Be Completed',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                    color: ShadowTheme.textPrimary,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  message,
                  style: const TextStyle(
                    fontSize: 13,
                    color: ShadowTheme.textSecondary,
                    height: 1.45,
                  ),
                ),
                if (onRetry != null) ...[
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: onRetry,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: ShadowTheme.accentBright,
                      side: const BorderSide(color: ShadowTheme.borderAccent),
                    ),
                    icon: const Icon(Icons.refresh_rounded, size: 17),
                    label: const Text('Retry'),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class RiskAssessmentCard extends StatelessWidget {
  final ScanResult result;

  const RiskAssessmentCard({super.key, required this.result});

  double get _visualSeverityFactor {
    switch (result.riskLevel) {
      case RiskLevel.high:
        return 0.88;
      case RiskLevel.medium:
        return 0.54;
      case RiskLevel.low:
        return 0.20;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = result.riskLevel.color;

    return TweenAnimationBuilder<double>(
      key: ValueKey('${result.id}-${result.timestamp.millisecondsSinceEpoch}'),
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 380),
      curve: Curves.easeOutCubic,
      builder: (context, anim, child) {
        return Opacity(
          opacity: anim,
          child: Transform.translate(
            offset: Offset(0, 10 * (1 - anim)),
            child: child,
          ),
        );
      },
      child: ShadowCard(
        glow: true,
        borderColor: color.withValues(alpha: 0.50),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            color.withValues(alpha: 0.14),
            ShadowTheme.bgCard,
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 10,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                RiskBadge(level: result.riskLevel),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: ShadowTheme.bgDeep,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: ShadowTheme.borderSubtle),
                  ),
                  child: Text(
                    result.scamCategory,
                    style: const TextStyle(
                      color: ShadowTheme.textPrimary,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                  decoration: BoxDecoration(
                    color: ShadowTheme.bgDeep,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: ShadowTheme.borderSubtle),
                  ),
                  child: Text(
                    result.language == 'hi' ? 'हिन्दी' : 'English',
                    style: const TextStyle(
                      color: ShadowTheme.accentBright,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: _visualSeverityFactor),
                duration: const Duration(milliseconds: 520),
                curve: Curves.easeOutCubic,
                builder: (context, value, _) {
                  return LinearProgressIndicator(
                    value: value,
                    minHeight: 7,
                    backgroundColor: ShadowTheme.bgDeep,
                    valueColor: AlwaysStoppedAnimation<Color>(color),
                  );
                },
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'AI ADVISORY EXPLANATION',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.4,
                color: ShadowTheme.textSecondary,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              result.explanation,
              style: const TextStyle(
                color: ShadowTheme.textPrimary,
                fontSize: 14,
                height: 1.55,
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'DETECTED WARNING SIGNS',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.4,
                color: ShadowTheme.textSecondary,
              ),
            ),
            const SizedBox(height: 10),
            if (result.indicators.isEmpty)
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: ShadowTheme.bgDeep,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: ShadowTheme.borderSubtle),
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.info_outline_rounded,
                      color: ShadowTheme.riskLow,
                      size: 18,
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'No strong fraud indicators were identified. Still verify unknown senders independently.',
                        style: TextStyle(
                          color: ShadowTheme.textSecondary,
                          fontSize: 13,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              )
            else
              Column(
                children: result.indicators.map((indicator) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: ShadowTheme.bgDeep,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: color.withValues(alpha: 0.32),
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            result.riskLevel.icon,
                            color: color,
                            size: 17,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              indicator,
                              style: const TextStyle(
                                fontSize: 13,
                                color: ShadowTheme.textPrimary,
                                height: 1.45,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            if (result.safetyActions.isNotEmpty) ...[
              const SizedBox(height: 16),
              const Text(
                'RECOMMENDED SAFETY ACTIONS',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.4,
                  color: ShadowTheme.textSecondary,
                ),
              ),
              const SizedBox(height: 10),
              Column(
                children: result.safetyActions.map((action) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: ShadowTheme.bgDeep,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: ShadowTheme.borderSubtle),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.check_circle_outline_rounded,
                            color: ShadowTheme.accentBright,
                            size: 17,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              action,
                              style: const TextStyle(
                                fontSize: 13,
                                color: ShadowTheme.textSecondary,
                                height: 1.45,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: ShadowTheme.bgDeep.withValues(alpha: 0.75),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: ShadowTheme.borderSubtle),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.privacy_tip_outlined,
                    size: 16,
                    color: ShadowTheme.textMuted,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Advisory AI output (${result.modelUsed}) saved to PostgreSQL. '
                      'No AI system is 100% certain — always verify through official channels.',
                      style: const TextStyle(
                        fontSize: 11.5,
                        color: ShadowTheme.textMuted,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget? trailing;

  const SectionHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.6,
                  color: ShadowTheme.textSecondary,
                ),
              ),
              if (subtitle != null) ...[
                const SizedBox(height: 4),
                Text(
                  subtitle!,
                  style: const TextStyle(
                    fontSize: 12.5,
                    color: ShadowTheme.textMuted,
                  ),
                ),
              ],
            ],
          ),
        ),
        ?trailing,
      ],
    );
  }
}

String formatRelativeTime(DateTime time) {
  final diff = DateTime.now().difference(time);
  if (diff.inSeconds < 60) return 'Just now';
  if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
  if (diff.inHours < 24) return '${diff.inHours}h ago';
  return '${diff.inDays}d ago';
}
