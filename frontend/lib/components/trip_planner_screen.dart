import 'package:flutter/material.dart';

class TripRouteTemplate {
  const TripRouteTemplate({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.stopsCount,
    required this.durationLabel,
  });

  final String id;
  final String title;
  final String subtitle;
  final int stopsCount;
  final String durationLabel;
}

class TripPlannerScreen extends StatefulWidget {
  const TripPlannerScreen({
    super.key,
    this.userName = 'Alex Miller',
    this.recentSearches = const ['Limbe Coast', 'Mount Cameroon', 'Buea Trails'],
    this.routeTemplates = _defaultRoutes,
    this.onSettingsTap,
    this.onDestinationSubmit,
    this.onQuickActionTap,
    this.onRouteTap,
    this.currentNavIndex = 0,
    this.onNavTap,
  });

  final String userName;
  final List<String> recentSearches;
  final List<TripRouteTemplate> routeTemplates;
  final VoidCallback? onSettingsTap;
  final ValueChanged<String>? onDestinationSubmit;
  final ValueChanged<String>? onQuickActionTap;
  final ValueChanged<TripRouteTemplate>? onRouteTap;
  final int currentNavIndex;
  final ValueChanged<int>? onNavTap;

  static const List<TripRouteTemplate> _defaultRoutes = [
    TripRouteTemplate(
      id: 'route_1',
      title: 'Coastal Weekend',
      subtitle: 'Botanic garden, beach walk & seafood stops',
      stopsCount: 4,
      durationLabel: '2 days',
    ),
    TripRouteTemplate(
      id: 'route_2',
      title: 'Highland Trek',
      subtitle: 'Ridge viewpoints, gear checklist & waypoints',
      stopsCount: 6,
      durationLabel: '3 days',
    ),
  ];

  @override
  State<TripPlannerScreen> createState() => _TripPlannerScreenState();
}

class _TripPlannerScreenState extends State<TripPlannerScreen> {
  final TextEditingController _destinationController = TextEditingController();
  late List<String> _recent;

  @override
  void initState() {
    super.initState();
    _recent = List<String>.from(widget.recentSearches);
  }

  @override
  void dispose() {
    _destinationController.dispose();
    super.dispose();
  }

  void _submitDestination(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) return;

    setState(() {
      _recent.remove(trimmed);
      _recent.insert(0, trimmed);
    });
    widget.onDestinationSubmit?.call(trimmed);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    const brandNavy = Color(0xFF0E3A53);

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          children: [
            // Header row: avatar + name + settings
            Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: brandNavy.withValues(alpha: 0.12),
                  child: const Icon(Icons.person_outline, color: brandNavy),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.userName,
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        'Trip Planner',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: 'Settings',
                  onPressed: widget.onSettingsTap ?? () {},
                  icon: const Icon(Icons.settings_outlined),
                ),
              ],
            ),

            const SizedBox(height: 18),

            // Headline
            Text(
              "Let's plan your next trip",
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
                letterSpacing: -0.3,
              ),
            ),

            const SizedBox(height: 14),

            // Destination search field
            TextField(
              controller: _destinationController,
              textInputAction: TextInputAction.search,
              onSubmitted: _submitDestination,
              decoration: InputDecoration(
                hintText: 'Where would you like to go?',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  tooltip: 'Start planning',
                  onPressed: () => _submitDestination(_destinationController.text),
                  icon: const Icon(Icons.arrow_forward_rounded),
                ),
                filled: true,
                fillColor:
                    colorScheme.surfaceContainerHighest.withValues(alpha: 0.55),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Recent searches
            Text(
              'Recent Searches',
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _recent
                  .map(
                    (term) => ActionChip(
                      label: Text(term),
                      avatar: const Icon(Icons.history_rounded, size: 16),
                      onPressed: () {
                        _destinationController.text = term;
                        _submitDestination(term);
                      },
                    ),
                  )
                  .toList(),
            ),

            const SizedBox(height: 20),

            // Quick actions row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _QuickActionTile(
                  icon: Icons.favorite_border,
                  label: 'Saved',
                  color: const Color(0xFFC64747),
                  onTap: () => widget.onQuickActionTap?.call('Saved'),
                ),
                _QuickActionTile(
                  icon: Icons.alt_route_rounded,
                  label: 'Routes',
                  color: brandNavy,
                  onTap: () => widget.onQuickActionTap?.call('Routes'),
                ),
                _QuickActionTile(
                  icon: Icons.notifications_none_rounded,
                  label: 'Alerts',
                  color: const Color(0xFFE09F3E),
                  onTap: () => widget.onQuickActionTap?.call('Alerts'),
                ),
                _QuickActionTile(
                  icon: Icons.menu_book_outlined,
                  label: 'Guides',
                  color: const Color(0xFF1F7A6E),
                  onTap: () => widget.onQuickActionTap?.call('Guides'),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Top routes & checklists
            Text(
              'Top Routes & Checklists',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 10),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: widget.routeTemplates.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.05,
              ),
              itemBuilder: (context, index) {
                final route = widget.routeTemplates[index];
                return _RouteTemplateCard(
                  route: route,
                  onTap: () => widget.onRouteTap?.call(route),
                );
              },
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

class _QuickActionTile extends StatelessWidget {
  const _QuickActionTile({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
        child: Column(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 22),
            ),
            const SizedBox(height: 6),
            Text(
              label,
              style: theme.textTheme.labelMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RouteTemplateCard extends StatelessWidget {
  const _RouteTemplateCard({
    required this.route,
    required this.onTap,
  });

  final TripRouteTemplate route;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      color: colorScheme.surfaceContainerLowest,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: colorScheme.outlineVariant),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      Icons.checklist_rounded,
                      size: 18,
                      color: colorScheme.onPrimaryContainer,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    route.durationLabel,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              Text(
                route.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                route.subtitle,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                '${route.stopsCount} stops',
                style: theme.textTheme.labelSmall?.copyWith(
                  color: colorScheme.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
