import 'package:flutter/material.dart';

class TrackedVisitor {
  const TrackedVisitor({
    required this.id,
    required this.name,
    required this.sectorLabel,
    required this.distanceKm,
    required this.lastPingLabel,
    this.isInGroup = true,
    this.isAlertActive = false,
    this.avatarUrl,
  });

  final String id;
  final String name;
  final String sectorLabel;
  final double distanceKm;
  final String lastPingLabel;
  final bool isInGroup;
  final bool isAlertActive;
  final String? avatarUrl;
}

class TrackPeopleScreen extends StatefulWidget {
  const TrackPeopleScreen({
    super.key,
    this.visitors = _defaultVisitors,
    this.onLocateVisitor,
    this.onMessageVisitor,
    this.onShareLocation,
    this.currentNavIndex = 3,
    this.onNavTap,
  });

  final List<TrackedVisitor> visitors;
  final ValueChanged<TrackedVisitor>? onLocateVisitor;
  final ValueChanged<TrackedVisitor>? onMessageVisitor;
  final VoidCallback? onShareLocation;
  final int currentNavIndex;
  final ValueChanged<int>? onNavTap;

  static const List<TrackedVisitor> _defaultVisitors = [
    TrackedVisitor(
      id: 'vis_1',
      name: 'Alex Miller',
      sectorLabel: 'Upper Ridge Trail • Sector 4',
      distanceKm: 0.4,
      lastPingLabel: '1 min ago',
      isInGroup: true,
      isAlertActive: true,
    ),
    TrackedVisitor(
      id: 'vis_2',
      name: 'Emmanuel Ndi',
      sectorLabel: 'Botanic Gate • Lead Guide',
      distanceKm: 1.2,
      lastPingLabel: '2 min ago',
      isInGroup: true,
    ),
    TrackedVisitor(
      id: 'vis_3',
      name: 'Clarisse T.',
      sectorLabel: 'Palm Walk Loop',
      distanceKm: 2.1,
      lastPingLabel: '6 min ago',
      isInGroup: false,
    ),
  ];

  @override
  State<TrackPeopleScreen> createState() => _TrackPeopleScreenState();
}

class _TrackPeopleScreenState extends State<TrackPeopleScreen> {
  final TextEditingController _queryController = TextEditingController();
  int _selectedTab = 0; // 0 = Nearby, 1 = Group

  @override
  void dispose() {
    _queryController.dispose();
    super.dispose();
  }

  List<TrackedVisitor> get _filteredVisitors {
    final q = _queryController.text.trim().toLowerCase();
    return widget.visitors.where((visitor) {
      final matchesTab = _selectedTab == 0 || visitor.isInGroup;
      final matchesQuery = q.isEmpty ||
          visitor.name.toLowerCase().contains(q) ||
          visitor.sectorLabel.toLowerCase().contains(q);
      return matchesTab && matchesQuery;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    const brandNavy = Color(0xFF0E3A53);
    const accentTeal = Color(0xFF1F7A6E);
    const alertRed = Color(0xFFC64747);
    final list = _filteredVisitors;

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
          'Track People',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'Share my live location',
            onPressed: widget.onShareLocation ?? () {},
            icon: const Icon(Icons.share_location_rounded, size: 22),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 10),
              child: TextField(
                controller: _queryController,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  hintText: 'Find fellow visitor or guide...',
                  prefixIcon: const Icon(Icons.search, size: 20),
                  filled: true,
                  fillColor: colorScheme.surfaceContainerHighest
                      .withValues(alpha: 0.5),
                  contentPadding: const EdgeInsets.symmetric(vertical: 11),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SizedBox(
                width: double.infinity,
                child: SegmentedButton<int>(
                  segments: const [
                    ButtonSegment(value: 0, label: Text('Nearby')),
                    ButtonSegment(value: 1, label: Text('Group')),
                  ],
                  selected: {_selectedTab},
                  onSelectionChanged: (selection) {
                    setState(() => _selectedTab = selection.first);
                  },
                  showSelectedIcon: false,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: list.isEmpty
                  ? Center(
                      child: Text(
                        'No active travelers in this view.',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(16, 2, 16, 20),
                      itemCount: list.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        final visitor = list[index];
                        final statusColor =
                            visitor.isAlertActive ? alertRed : accentTeal;

                        return Card(
                          margin: EdgeInsets.zero,
                          elevation: 0,
                          color: colorScheme.surfaceContainerLowest,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                            side: BorderSide(
                              color: visitor.isAlertActive
                                  ? alertRed.withValues(alpha: 0.45)
                                  : colorScheme.outlineVariant,
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Row(
                              children: [
                                CircleAvatar(
                                  radius: 22,
                                  backgroundColor:
                                      brandNavy.withValues(alpha: 0.1),
                                  backgroundImage: visitor.avatarUrl != null
                                      ? NetworkImage(visitor.avatarUrl!)
                                      : null,
                                  child: visitor.avatarUrl == null
                                      ? const Icon(
                                          Icons.person_outline_rounded,
                                          color: brandNavy,
                                        )
                                      : null,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              visitor.name,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: theme.textTheme.titleSmall
                                                  ?.copyWith(
                                                fontWeight: FontWeight.w700,
                                              ),
                                            ),
                                          ),
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 8,
                                              vertical: 2,
                                            ),
                                            decoration: BoxDecoration(
                                              color: statusColor.withValues(
                                                  alpha: 0.12),
                                              borderRadius:
                                                  BorderRadius.circular(999),
                                            ),
                                            child: Text(
                                              visitor.isAlertActive
                                                  ? 'SOS'
                                                  : '${visitor.distanceKm.toStringAsFixed(1)} km',
                                              style: theme.textTheme.labelSmall
                                                  ?.copyWith(
                                                color: statusColor,
                                                fontWeight: FontWeight.w800,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        visitor.sectorLabel,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: theme.textTheme.bodySmall
                                            ?.copyWith(
                                          color: colorScheme.onSurfaceVariant,
                                        ),
                                      ),
                                      const SizedBox(height: 3),
                                      Text(
                                        'Updated ${visitor.lastPingLabel}',
                                        style: theme.textTheme.labelSmall
                                            ?.copyWith(
                                          color: colorScheme.onSurfaceVariant,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 6),
                                IconButton(
                                  tooltip: 'Locate',
                                  onPressed: () =>
                                      widget.onLocateVisitor?.call(visitor),
                                  icon: const Icon(
                                    Icons.my_location_rounded,
                                    size: 20,
                                    color: brandNavy,
                                  ),
                                ),
                                IconButton(
                                  tooltip: 'Message',
                                  onPressed: () =>
                                      widget.onMessageVisitor?.call(visitor),
                                  icon: Icon(
                                    Icons.chat_bubble_outline_rounded,
                                    size: 20,
                                    color: colorScheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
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
