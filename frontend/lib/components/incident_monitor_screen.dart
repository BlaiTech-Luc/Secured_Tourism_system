import 'package:flutter/material.dart';

class IncidentUpdate {
  const IncidentUpdate({
    required this.id,
    required this.title,
    required this.detail,
    required this.timeLabel,
    this.isUrgent = false,
  });

  final String id;
  final String title;
  final String detail;
  final String timeLabel;
  final bool isUrgent;
}

class IncidentMonitorScreen extends StatefulWidget {
  const IncidentMonitorScreen({
    super.key,
    this.incidentTitle = 'SOS Alert — Upper Ridge Trail',
    this.travelerName = 'Alex Miller',
    this.locationLabel = 'Buea Slope • Sector 4',
    this.updates = _defaultUpdates,
    this.onDispatchAssistance,
    this.onResolveIncident,
    this.currentNavIndex = 3,
    this.onNavTap,
  });

  final String incidentTitle;
  final String travelerName;
  final String locationLabel;
  final List<IncidentUpdate> updates;
  final ValueChanged<String>? onDispatchAssistance;
  final VoidCallback? onResolveIncident;
  final int currentNavIndex;
  final ValueChanged<int>? onNavTap;

  static const List<IncidentUpdate> _defaultUpdates = [
    IncidentUpdate(
      id: 'upd_1',
      title: 'Ranger patrol assigned',
      detail: 'Sector 4 mobile unit acknowledged SOS ping.',
      timeLabel: '1 min ago',
      isUrgent: true,
    ),
    IncidentUpdate(
      id: 'upd_2',
      title: 'GPS coordinates locked',
      detail: 'Accuracy within 12m near trail marker B-07.',
      timeLabel: '3 min ago',
    ),
    IncidentUpdate(
      id: 'upd_3',
      title: 'Trusted contacts notified',
      detail: 'SMS & live link dispatched to 2 emergency contacts.',
      timeLabel: '5 min ago',
    ),
  ];

  @override
  State<IncidentMonitorScreen> createState() => _IncidentMonitorScreenState();
}

class _IncidentMonitorScreenState extends State<IncidentMonitorScreen> {
  bool _assistanceDispatched = false;
  bool _resolved = false;

  void _handleDispatch() {
    setState(() => _assistanceDispatched = true);
    widget.onDispatchAssistance?.call(widget.incidentTitle);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text('Assistance dispatched to Sector 4.')),
      );
  }

  void _handleResolve() {
    setState(() => _resolved = true);
    widget.onResolveIncident?.call();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    const brandNavy = Color(0xFF0E3A53);
    const alertRed = Color(0xFFC64747);
    const statusGreen = Color(0xFF1F7A6E);
    final stateColor = _resolved ? statusGreen : alertRed;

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
        title: Text(
          'Incident Monitor',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 14),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: stateColor.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              _resolved ? 'RESOLVED' : 'LIVE',
              style: theme.textTheme.labelSmall?.copyWith(
                color: stateColor,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
                children: [
                  // Active SOS banner card
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: stateColor.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: stateColor.withValues(alpha: 0.35),
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            color: stateColor.withValues(alpha: 0.16),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            _resolved
                                ? Icons.check_circle_outline_rounded
                                : Icons.sos_rounded,
                            color: stateColor,
                            size: 22,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.incidentTitle,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w800,
                                  color: stateColor,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '${widget.travelerName} • ${widget.locationLabel}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 14),

                  // Incident map viewport
                  Container(
                    height: 175,
                    decoration: BoxDecoration(
                      color: colorScheme.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: colorScheme.outlineVariant),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        CustomPaint(
                          painter: _IncidentMapPainter(
                            pinColor: stateColor,
                            gridColor: colorScheme.outlineVariant
                                .withValues(alpha: 0.45),
                          ),
                        ),
                        Positioned(
                          left: 12,
                          bottom: 12,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: colorScheme.surface
                                  .withValues(alpha: 0.94),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: colorScheme.outlineVariant,
                              ),
                            ),
                            child: Text(
                              '4.1592° N, 9.2435° E',
                              style: theme.textTheme.labelSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 18),

                  // Recent Updates header
                  Text(
                    'Recent Updates',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),

                  ...widget.updates.map(
                    (item) => Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: colorScheme.surfaceContainerLowest,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: colorScheme.outlineVariant),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 9,
                            height: 9,
                            margin: const EdgeInsets.only(top: 5),
                            decoration: BoxDecoration(
                              color: item.isUrgent ? alertRed : brandNavy,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        item.title,
                                        style: theme.textTheme.titleSmall
                                            ?.copyWith(
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                    Text(
                                      item.timeLabel,
                                      style:
                                          theme.textTheme.labelSmall?.copyWith(
                                        color: colorScheme.onSurfaceVariant,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  item.detail,
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: colorScheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Bottom action controls
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 14),
              child: Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 50,
                      child: FilledButton.icon(
                        onPressed: _resolved ? null : _handleDispatch,
                        style: FilledButton.styleFrom(
                          backgroundColor: brandNavy,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        icon: Icon(
                          _assistanceDispatched
                              ? Icons.check_rounded
                              : Icons.local_shipping_outlined,
                          size: 19,
                        ),
                        label: Text(
                          _assistanceDispatched
                              ? 'Dispatched'
                              : 'Dispatch Assistance',
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  SizedBox(
                    height: 50,
                    child: OutlinedButton(
                      onPressed: _resolved ? null : _handleResolve,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: statusGreen,
                        side: BorderSide(color: colorScheme.outlineVariant),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: Text(
                        _resolved ? 'Resolved' : 'Resolve',
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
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

class _IncidentMapPainter extends CustomPainter {
  const _IncidentMapPainter({
    required this.pinColor,
    required this.gridColor,
  });

  final Color pinColor;
  final Color gridColor;

  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = gridColor
      ..strokeWidth = 1;

    const step = 30.0;
    for (double x = 0; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (double y = 0; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    final center = Offset(size.width * 0.56, size.height * 0.52);
    canvas.drawCircle(
      center,
      34,
      Paint()..color = pinColor.withValues(alpha: 0.14),
    );
    canvas.drawCircle(
      center,
      18,
      Paint()..color = pinColor.withValues(alpha: 0.25),
    );
    canvas.drawCircle(center, 7, Paint()..color = pinColor);
  }

  @override
  bool shouldRepaint(covariant _IncidentMapPainter oldDelegate) {
    return oldDelegate.pinColor != pinColor || oldDelegate.gridColor != gridColor;
  }
}

