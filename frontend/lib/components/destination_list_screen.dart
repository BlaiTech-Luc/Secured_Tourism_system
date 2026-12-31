import 'package:flutter/material.dart';

class DestinationEntry {
  const DestinationEntry({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.rating,
    required this.reviewCount,
    required this.imageUrl,
    this.isFeatured = false,
    this.isFavorite = false,
  });

  final String id;
  final String name;
  final String subtitle;
  final double rating;
  final int reviewCount;
  final String imageUrl;
  final bool isFeatured;
  final bool isFavorite;

  DestinationEntry copyWith({bool? isFavorite}) {
    return DestinationEntry(
      id: id,
      name: name,
      subtitle: subtitle,
      rating: rating,
      reviewCount: reviewCount,
      imageUrl: imageUrl,
      isFeatured: isFeatured,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}

class DestinationListScreen extends StatefulWidget {
  const DestinationListScreen({
    super.key,
    this.destinations = _defaultDestinations,
    this.onDestinationTap,
    this.onFavoriteToggle,
    this.currentNavIndex = 1,
    this.onNavTap,
  });

  final List<DestinationEntry> destinations;
  final ValueChanged<DestinationEntry>? onDestinationTap;
  final ValueChanged<DestinationEntry>? onFavoriteToggle;
  final int currentNavIndex;
  final ValueChanged<int>? onNavTap;

  static const List<DestinationEntry> _defaultDestinations = [
    DestinationEntry(
      id: 'dest_1',
      name: 'Lake Awing',
      subtitle: 'Crater lake & mist trails • Northwest',
      rating: 4.8,
      reviewCount: 164,
      imageUrl: 'https://picsum.photos/seed/lakeawing/300/300',
      isFeatured: true,
    ),
    DestinationEntry(
      id: 'dest_2',
      name: 'Ekom-Nkam Waterfalls',
      subtitle: 'Twin 80m cascades in lush rainforest',
      rating: 4.9,
      reviewCount: 240,
      imageUrl: 'https://picsum.photos/seed/ekom/300/300',
      isFeatured: true,
    ),
    DestinationEntry(
      id: 'dest_3',
      name: 'Mount Cameroon Peak',
      subtitle: 'Guided summit trek & volcanic ridges',
      rating: 4.7,
      reviewCount: 198,
      imageUrl: 'https://picsum.photos/seed/mtcam/300/300',
      isFeatured: false,
    ),
    DestinationEntry(
      id: 'dest_4',
      name: 'Waza National Park',
      subtitle: 'Savannah wildlife reserve • Far North',
      rating: 4.6,
      reviewCount: 132,
      imageUrl: 'https://picsum.photos/seed/waza/300/300',
      isFeatured: false,
    ),
  ];

  @override
  State<DestinationListScreen> createState() => _DestinationListScreenState();
}

class _DestinationListScreenState extends State<DestinationListScreen> {
  late List<DestinationEntry> _items;
  int _selectedSegment = 0; // 0 = Overview (All), 1 = Featured

  @override
  void initState() {
    super.initState();
    _items = List<DestinationEntry>.from(widget.destinations);
  }

  @override
  void didUpdateWidget(covariant DestinationListScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.destinations != widget.destinations) {
      _items = List<DestinationEntry>.from(widget.destinations);
    }
  }

  void _handleFavoriteToggle(DestinationEntry item) {
    final updated = item.copyWith(isFavorite: !item.isFavorite);
    setState(() {
      final index = _items.indexWhere((e) => e.id == item.id);
      if (index != -1) {
        _items[index] = updated;
      }
    });
    widget.onFavoriteToggle?.call(updated);
  }

  List<DestinationEntry> get _visibleItems {
    if (_selectedSegment == 1) {
      return _items.where((e) => e.isFeatured).toList();
    }
    return _items;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final visible = _visibleItems;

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
          'Destination List',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: SizedBox(
                width: double.infinity,
                child: SegmentedButton<int>(
                  segments: const [
                    ButtonSegment(value: 0, label: Text('Overview')),
                    ButtonSegment(value: 1, label: Text('Featured')),
                  ],
                  selected: {_selectedSegment},
                  onSelectionChanged: (selection) {
                    setState(() => _selectedSegment = selection.first);
                  },
                  showSelectedIcon: false,
                ),
              ),
            ),
            Expanded(
              child: visible.isEmpty
                  ? Center(
                      child: Text(
                        'No destinations available.',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                      itemCount: visible.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final item = visible[index];
                        return _DestinationCard(
                          item: item,
                          onTap: () => widget.onDestinationTap?.call(item),
                          onFavoriteToggle: () => _handleFavoriteToggle(item),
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

class _DestinationCard extends StatelessWidget {
  const _DestinationCard({
    required this.item,
    required this.onTap,
    required this.onFavoriteToggle,
  });

  final DestinationEntry item;
  final VoidCallback onTap;
  final VoidCallback onFavoriteToggle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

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
                    item.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: colorScheme.surfaceContainerHighest,
                      child: const Icon(Icons.landscape_outlined),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      item.subtitle,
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
                          '${item.rating.toStringAsFixed(1)} (${item.reviewCount})',
                          style: theme.textTheme.labelMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: item.isFavorite ? 'Remove favorite' : 'Save',
                onPressed: onFavoriteToggle,
                icon: Icon(
                  item.isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: item.isFavorite
                      ? Colors.redAccent
                      : colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
