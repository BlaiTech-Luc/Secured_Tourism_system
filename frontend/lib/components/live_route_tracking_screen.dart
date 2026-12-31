import 'package:flutter/material.dart';

class LiveRouteTelemetry {
  const LiveRouteTelemetry({
    required this.routeName,
    required this.destinationName,
    required this.estimatedMinutes,
    required this.distanceRemainingKm,
    required this.progress,
    required this.nextWaypoint,
    this.isGpsActive = true,
  });

  final String routeName;
  final String destinationName;
  final int estimatedMinutes;
  final double distanceRemainingKm;
  final double progress; // 0.0 to 1.0
  final String nextWaypoint;
  final bool isGpsActive;
}

class LiveRouteTrackingScreen extends StatefulWidget {
  const LiveRouteTrackingScreen({
    super.key,
    this.telemetry = _defaultTelemetry,
    this.onToggleNavigation,
    this.onEmergencyCall,
    this.onRecenterMap,
    this.currentNavIndex = 1,
    this.onNavTap,
  });

  final LiveRouteTelemetry telemetry;
  final ValueChanged<bool>? onToggleNavigation;
  final VoidCallback? onEmergencyCall;
  final VoidCallback? onRecenterMap;
  final int currentNavIndex;
  final ValueChanged<int>? onNavTap;

  static const LiveRouteTelemetry _defaultTelemetry = LiveRouteTelemetry(
    routeName: 'Live Route Tracking',
    destinationName: 'Limbe Botanic Garden',
    estimatedMinutes: 25,
    distanceRemainingKm: 1.5,
    progress: 0.72,
    nextWaypoint: 'Jungle Trail Junction • 350 m',
  );

  @override
  State<LiveRouteTrackingScreen> createState() =>
      _LiveRouteTrackingScreenState();
}

class _LiveRouteTrackingScreenState extends State<LiveRouteTrackingScreen> {
  bool _isNavigating = true;

  void _toggleNavigation() {
    setState(() => _isNavigating = !_isNavigating);
    widget.onToggleNavigation?.call(_isNavigating);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    const brandNavy = Color(0xFF0E3A53);
    const accentTeal = Color(0xFF1F7A6E);
    final data = widget.telemetry;
    final progressPercent = (data.progress.clamp(0.0, 1.0) * 100).round();

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        backgroundColor: colorScheme.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: _isNavigating ? accentTeal : const Color(0xFFE09F3E),
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              data.routeName,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Recenter map',
            onPressed: widget.onRecenterMap ?? () {},
            icon: const Icon(Icons.my_location_rounded, size: 20),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Interactive route map canvas
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: colorScheme.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: colorScheme.outlineVariant),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      CustomPaint(
                        painter: _RouteMapPainter(
                          progress: data.progress,
                          routeColor: brandNavy,
                          accentColor: accentTeal,
                          gridColor:
                              colorScheme.outlineVariant.withValues(alpha: 0.4),
                        ),
                      ),
                      // Destination badge
                      Positioned(
                        top: 12,
                        left: 12,
                        right: 12,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: colorScheme.surface.withValues(alpha: 0.94),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: colorScheme.outlineVariant,
                            ),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.turn_slight_right_rounded,
                                color: brandNavy,
                                size: 20,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  data.nextWaypoint,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: theme.textTheme.labelLarge?.copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: accentTeal.withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: Text(
                                  data.isGpsActive ? 'GPS Live' : 'Offline',
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    color: accentTeal,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 14),

              // Telemetry metrics card
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainerLowest,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: colorScheme.outlineVariant),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: _TelemetryMetric(
                            label: 'Est. Time',
                            value: '${data.estimatedMinutes} min',
                          ),
                        ),
                        Container(
                          width: 1,
                          height: 34,
                          color: colorScheme.outlineVariant,
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(left: 14),
                            child: _TelemetryMetric(
                              label: 'Remaining',
                              value:
                                  '${data.distanceRemainingKm.toStringAsFixed(1)} km ($progressPercent%)',
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(999),
                      child: LinearProgressIndicator(
                        value: data.progress.clamp(0.0, 1.0),
                        minHeight: 7,
                        backgroundColor: colorScheme.surfaceContainerHighest,
                        valueColor:
                            const AlwaysStoppedAnimation<Color>(accentTeal),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 14),

              // Primary navigation CTA + quick call button
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 50,
                      child: FilledButton.icon(
                        onPressed: _toggleNavigation,
                        style: FilledButton.styleFrom(
                          backgroundColor: brandNavy,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        icon: Icon(
                          _isNavigating
                              ? Icons.pause_rounded
                              : Icons.play_arrow_rounded,
                          size: 20,
                        ),
                        label: Text(
                          _isNavigating
                              ? 'Pause Navigation'
                              : 'Resume Navigation',
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  SizedBox(
                    width: 50,
                    height: 50,
                    child: FilledButton(
                      onPressed: widget.onEmergencyCall ?? () {},
                      style: FilledButton.styleFrom(
                        backgroundColor: accentTeal,
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.zero,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: const Icon(Icons.phone_in_talk_rounded, size: 22),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: widget.currentNavIndex,
        onDestinationSelected: widget.onNavTap,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore),
            label: 'Explore',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border),
            selectedIcon: Icon(Icons.favorite),
            label: 'Saved',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class _TelemetryMetric extends StatelessWidget {
  const _TelemetryMetric({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: theme.textTheme.labelSmall?.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}

class _RouteMapPainter extends CustomPainter {
  const _RouteMapPainter({
    required this.progress,
    required this.routeColor,
    required this.accentColor,
    required this.gridColor,
  });

  final double progress;
  final Color routeColor;
  final Color accentColor;
  final Color gridColor;

  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = gridColor
      ..strokeWidth = 1;

    const step = 36.0;
    for (double x = 0; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (double y = 0; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    final start = Offset(size.width * 0.22, size.height * 0.78);
    final control = Offset(size.width * 0.45, size.height * 0.56);
    final end = Offset(size.width * 0.76, size.height * 0.32);

    final fullPath = Path()
      ..moveTo(start.dx, start.dy)
      ..quadraticBezierTo(control.dx, control.dy, end.dx, end.dy);

    final remainingPaint = Paint()
      ..color = routeColor.withValues(alpha: 0.28)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(fullPath, remainingPaint);

    final metrics = fullPath.computeMetrics().first;
    final currentLen = metrics.length * progress.clamp(0.0, 1.0);
    final completedPath = metrics.extractPath(0, currentLen);

    final completedPaint = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(completedPath, completedPaint);

    final currentPos =
        metrics.getTangentForOffset(currentLen)?.position ?? start;

    // Destination halo
    canvas.drawCircle(
      end,
      18,
      Paint()..color = accentColor.withValues(alpha: 0.16),
    );
    canvas.drawCircle(end, 7, Paint()..color = accentColor);

    // Start marker
    canvas.drawCircle(start, 6, Paint()..color = routeColor);

    // Current position marker
    canvas.drawCircle(
      currentPos,
      12,
      Paint()..color = routeColor.withValues(alpha: 0.2),
    );
    canvas.drawCircle(currentPos, 6, Paint()..color = routeColor);
  }

  @override
  bool shouldRepaint(covariant _RouteMapPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.routeColor != routeColor ||
        oldDelegate.accentColor != accentColor;
  }
}
