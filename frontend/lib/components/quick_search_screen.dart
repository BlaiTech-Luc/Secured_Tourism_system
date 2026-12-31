import 'package:flutter/material.dart';

class QuickSearchPlace {
  const QuickSearchPlace({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.category,
    required this.distance,
    required this.rating,
    required this.isOpen,
    required this.imageUrl,
  });

  final String id;
  final String name;
  final String subtitle;
  final String category;
  final String distance;
  final double rating;
  final bool isOpen;
  final String imageUrl;
}

class QuickSearchScreen extends StatefulWidget {
  const QuickSearchScreen({
    super.key,
    this.places = _defaultPlaces,
    this.onPlaceTap,
    this.onViewInteractiveMap,
    this.onFilterTap,
    this.currentNavIndex = 1,
    this.onNavTap,
  });

  final List<QuickSearchPlace> places;
  final ValueChanged<QuickSearchPlace>? onPlaceTap;
  final VoidCallback? onViewInteractiveMap;
  final VoidCallback? onFilterTap;
  final int currentNavIndex;
  final ValueChanged<int>? onNavTap;

  static const List<QuickSearchPlace> _defaultPlaces = [
    QuickSearchPlace(
      id: '1',
      name: 'Limbe Botanic Garden',
      subtitle: 'Botanical sanctuary • Southwest Region',
      category: 'Nature',
      distance: '1.2 km',
      rating: 4.8,
      isOpen: true,
      imageUrl: 'https://picsum.photos/seed/garden/300/300',
    ),
    QuickSearchPlace(
      id: '2',
      name: 'Old Town Art Gallery',
      subtitle: 'Contemporary & heritage exhibitions',
      category: 'Culture',
      distance: '2.4 km',
      rating: 4.6,
      isOpen: false,
      imageUrl: 'https://picsum.photos/seed/gallery/300/300',
    ),
    QuickSearchPlace(
      id: '3',
      name: 'Riverside Fish Market',
      subtitle: 'Fresh coastal grill & local specialties',
      category: 'Food',
      distance: '3.1 km',
      rating: 4.7,
      isOpen: true,
      imageUrl: 'https://picsum.photos/seed/market/300/300',
    ),
  ];

  @override
  State<QuickSearchScreen> createState() => _QuickSearchScreenState();
}

class _QuickSearchScreenState extends State<QuickSearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  final List<String> _categories = const [
    'All',
    'Culture',
    'Nature',
    'Food',
    'Parks',
  ];

  String _selectedCategory = 'All';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<QuickSearchPlace> get _filteredPlaces {
    final query = _searchController.text.trim().toLowerCase();
    return widget.places.where((place) {
      final matchesCategory =
          _selectedCategory == 'All' || place.category == _selectedCategory;
      final matchesQuery = query.isEmpty ||
          place.name.toLowerCase().contains(query) ||
          place.subtitle.toLowerCase().contains(query);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    const brandNavy = Color(0xFF0E3A53);
    final results = _filteredPlaces;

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
          'Quick Search',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'Filters',
            onPressed: widget.onFilterTap ?? () {},
            icon: const Icon(Icons.tune_rounded),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Search input
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: TextField(
                controller: _searchController,
                onChanged: (_) => setState(() {}),
                textInputAction: TextInputAction.search,
                decoration: InputDecoration(
                  hintText: 'Search destinations, parks, food...',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: _searchController.text.isEmpty
                      ? null
                      : IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () {
                            _searchController.clear();
                            setState(() {});
                          },
                        ),
                  filled: true,
                  fillColor:
                      colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),

            // Category chips
            SizedBox(
              height: 40,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                scrollDirection: Axis.horizontal,
                itemCount: _categories.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final category = _categories[index];
                  final selected = category == _selectedCategory;
                  return ChoiceChip(
                    label: Text(category),
                    selected: selected,
                    onSelected: (_) =>
                        setState(() => _selectedCategory = category),
                    selectedColor: brandNavy,
                    backgroundColor: colorScheme.surfaceContainerLowest,
                    labelStyle: theme.textTheme.labelLarge?.copyWith(
                      color: selected ? Colors.white : colorScheme.onSurface,
                      fontWeight: FontWeight.w600,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(999),
                      side: BorderSide(
                        color: selected
                            ? brandNavy
                            : colorScheme.outlineVariant,
                      ),
                    ),
                    showCheckmark: false,
                  );
                },
              ),
            ),

            const SizedBox(height: 12),

            // Results list
            Expanded(
              child: results.isEmpty
                  ? Center(
                      child: Text(
                        'No matching spots found.',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                      keyboardDismissBehavior:
                          ScrollViewKeyboardDismissBehavior.onDrag,
                      itemCount: results.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final place = results[index];
                        return _QuickSearchCard(
                          place: place,
                          onTap: () => widget.onPlaceTap?.call(place),
                        );
                      },
                    ),
            ),

            // Bottom Map CTA
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 14),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: FilledButton.icon(
                  onPressed: widget.onViewInteractiveMap ?? () {},
                  style: FilledButton.styleFrom(
                    backgroundColor: brandNavy,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  icon: const Icon(Icons.map_outlined, size: 20),
                  label: const Text(
                    'View on Interactive Map',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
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

class _QuickSearchCard extends StatelessWidget {
  const _QuickSearchCard({
    required this.place,
    required this.onTap,
  });

  final QuickSearchPlace place;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final statusColor =
        place.isOpen ? const Color(0xFF1F7A6E) : const Color(0xFFC64747);

    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      color: colorScheme.surfaceContainerLowest,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: colorScheme.outlineVariant),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: SizedBox(
                  width: 68,
                  height: 68,
                  child: Image.network(
                    place.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: colorScheme.surfaceContainerHighest,
                      child: const Icon(Icons.place_outlined),
                    ),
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
                            place.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: statusColor.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            place.isOpen ? 'Open' : 'Closed',
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: statusColor,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      place.subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(
                          Icons.star_rounded,
                          size: 16,
                          color: Color(0xFFE09F3E),
                        ),
                        const SizedBox(width: 3),
                        Text(
                          place.rating.toStringAsFixed(1),
                          style: theme.textTheme.labelMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Icon(
                          Icons.near_me_outlined,
                          size: 14,
                          color: colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(width: 3),
                        Text(
                          place.distance,
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
