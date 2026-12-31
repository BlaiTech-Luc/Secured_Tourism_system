import 'package:flutter/material.dart';

class LeaderboardEntry {
  const LeaderboardEntry({
    required this.id,
    required this.rank,
    required this.name,
    required this.highlightSpot,
    required this.distanceKm,
    required this.points,
    this.isCurrentUser = false,
  });

  final String id;
  final int rank;
  final String name;
  final String highlightSpot;
  final double distanceKm;
  final int points;
  final bool isCurrentUser;
}

class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({
    super.key,
    this.entries = _defaultEntries,
    this.onEntryTap,
    this.onShareTap,
    this.currentNavIndex = 3,
    this.onNavTap,
  });

  final List<LeaderboardEntry> entries;
  final ValueChanged<LeaderboardEntry>? onEntryTap;
  final VoidCallback? onShareTap;
  final int currentNavIndex;
  final ValueChanged<int>? onNavTap;

  static const List<LeaderboardEntry> _defaultEntries = [
    LeaderboardEntry(
      id: 'lb_1',
      rank: 1,
      name: 'Lake Awing Trail',
      highlightSpot: 'Crater Rim • 18 visits',
      distanceKm: 42.5,
      points: 1480,
    ),
    LeaderboardEntry(
      id: 'lb_2',
      rank: 2,
      name: 'Botanical Sanctuary',
      highlightSpot: 'Limbe Coast • 15 visits',
      distanceKm: 36.2,
      points: 1290,
      isCurrentUser: true,
    ),
    LeaderboardEntry(
      id: 'lb_3',
      rank: 3,
      name: 'Foumban Royal Palace',
      highlightSpot: 'Heritage Route • 12 visits',
      distanceKm: 29.8,
      points: 1110,
    ),
    LeaderboardEntry(
      id: 'lb_4',
      rank: 4,
      name: 'Lobé Waterfalls',
      highlightSpot: 'Kribi Shore • 10 visits',
      distanceKm: 24.0,
      points: 960,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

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
          'Leaderboard',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'Share leaderboard',
            onPressed: onShareTap ?? () {},
            icon: const Icon(Icons.share_outlined, size: 20),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            Text(
              'Welcome to leaderboard',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
                letterSpacing: -0.3,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Top explored destinations & active trail rankings this month.',
              style: theme.textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 16),
            ...entries.map(
              (entry) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _LeaderboardCard(
                  entry: entry,
                  onTap: () => onEntryTap?.call(entry),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentNavIndex,
        onDestinationSelected: onNavTap,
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

class _LeaderboardCard extends StatelessWidget {
  const _LeaderboardCard({
    required this.entry,
    required this.onTap,
  });

  final LeaderboardEntry entry;
  final VoidCallback onTap;

  Color _rankBadgeColor(int rank) {
    switch (rank) {
      case 1:
        return const Color(0xFFE09F3E);
      case 2:
        return const Color(0xFF1F7A6E);
      case 3:
        return const Color(0xFF0E3A53);
      default:
        return const Color(0xFF5C6F7E);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    const brandNavy = Color(0xFF0E3A53);
    final badgeColor = _rankBadgeColor(entry.rank);

    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      color: entry.isCurrentUser
          ? brandNavy.withValues(alpha: 0.04)
          : colorScheme.surfaceContainerLowest,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(
          color: entry.isCurrentUser
              ? brandNavy.withValues(alpha: 0.45)
              : colorScheme.outlineVariant,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          child: Row(
            children: [
              Container(
                width: 34,
                height: 34,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: badgeColor.withValues(alpha: 0.14),
                  shape: BoxShape.circle,
                ),
                child: Text(
                  '${entry.rank}',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: badgeColor,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            entry.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        if (entry.isCurrentUser)
                          Container(
                            margin: const EdgeInsets.only(left: 6),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: brandNavy,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              'You',
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(
                      entry.highlightSpot,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      '${entry.distanceKm.toStringAsFixed(1)} km • ${entry.points} pts',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: brandNavy,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                Icons.chevron_right_rounded,
                size: 20,
                color: colorScheme.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
