import 'package:flutter/material.dart';

class SavedPlaceItem {
  const SavedPlaceItem({
    required this.id,
    required this.name,
    required this.location,
    required this.category,
    required this.rating,
    required this.imageUrl,
    this.note,
  });

  final String id;
  final String name;
  final String location;
  final String category;
  final double rating;
  final String imageUrl;
  final String? note;
}

class SavedPlacesScreen extends StatefulWidget {
  const SavedPlacesScreen({
    super.key,
    this.items = _defaultItems,
    this.onPlaceTap,
    this.onPlanRoute,
    this.onRemoveSaved,
    this.currentNavIndex = 2,
    this.onNavTap,
  });

  final List<SavedPlaceItem> items;
  final ValueChanged<SavedPlaceItem>? onPlaceTap;
  final ValueChanged<SavedPlaceItem>? onPlanRoute;
  final ValueChanged<SavedPlaceItem>? onRemoveSaved;
  final int currentNavIndex;
  final ValueChanged<int>? onNavTap;

  static const List<SavedPlaceItem> _defaultItems = [
    SavedPlaceItem(
      id: 'sav_1',
      name: 'Limbe Botanic Garden',
      location: 'Limbe, Southwest Region',
      category: 'Parks',
      rating: 4.8,
      imageUrl: 'https://picsum.photos/seed/saved_limbe/300/300',
      note: 'Morning guided loop',
    ),
    SavedPlaceItem(
      id: 'sav_2',
      name: 'Mount Cameroon Peak',
      location: 'Buea, Southwest Region',
      category: 'Trails',
      rating: 4.7,
      imageUrl: 'https://picsum.photos/seed/saved_buea/300/300',
      note: 'Pack rain shell & gaiters',
    ),
    SavedPlaceItem(
      id: 'sav_3',
      name: 'Emmanuel Ndi',
      location: 'Limbe & Buea • Eco Guide',
      category: 'Guides',
      rating: 4.9,
      imageUrl: 'https://picsum.photos/seed/saved_guide/300/300',
      note: 'Confirmed availability',
    ),
  ];

  @override
  State<SavedPlacesScreen> createState() => _SavedPlacesScreenState();
}

class _SavedPlacesScreenState extends State<SavedPlacesScreen> {
  late List<SavedPlaceItem> _items;
  final List<String> _filters = const ['All', 'Parks', 'Trails', 'Guides'];
  String _selectedFilter = 'All';

  @override
  void initState() {
    super.initState();
    _items = List<SavedPlaceItem>.from(widget.items);
  }

  @override
  void didUpdateWidget(covariant SavedPlacesScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.items != widget.items) {
      _items = List<SavedPlaceItem>.from(widget.items);
    }
  }

  List<SavedPlaceItem> get _filteredItems {
    if (_selectedFilter == 'All') return _items;
    return _items.where((item) => item.category == _selectedFilter).toList();
  }

  void _removeItem(SavedPlaceItem item) {
    setState(() => _items.removeWhere((e) => e.id == item.id));
    widget.onRemoveSaved?.call(item);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text('Removed ${item.name} from Saved')),
      );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    const brandNavy = Color(0xFF0E3A53);
    final visible = _filteredItems;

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
          'Saved Places',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Filter chips
            SizedBox(
              height: 40,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                scrollDirection: Axis.horizontal,
                itemCount: _filters.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final filter = _filters[index];
                  final selected = filter == _selectedFilter;
                  return ChoiceChip(
                    label: Text(filter),
                    selected: selected,
                    onSelected: (_) => setState(() => _selectedFilter = filter),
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

            Expanded(
              child: visible.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Text(
                          'No saved items in $_selectedFilter.',
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(16, 2, 16, 20),
                      itemCount: visible.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final item = visible[index];
                        return Dismissible(
                          key: ValueKey(item.id),
                          direction: DismissDirection.endToStart,
                          onDismissed: (_) => _removeItem(item),
                          background: Container(
                            alignment: Alignment.centerRight,
                            padding: const EdgeInsets.only(right: 20),
                            decoration: BoxDecoration(
                              color: const Color(0xFFC64747),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: const Icon(
                              Icons.delete_outline_rounded,
                              color: Colors.white,
                            ),
                          ),
                          child: _SavedPlaceCard(
                            item: item,
                            onTap: () => widget.onPlaceTap?.call(item),
                            onPlanRoute: () => widget.onPlanRoute?.call(item),
                            onRemove: () => _removeItem(item),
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

class _SavedPlaceCard extends StatelessWidget {
  const _SavedPlaceCard({
    required this.item,
    required this.onTap,
    required this.onPlanRoute,
    required this.onRemove,
  });

  final SavedPlaceItem item;
  final VoidCallback onTap;
  final VoidCallback onPlanRoute;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    const brandNavy = Color(0xFF0E3A53);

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
                      child: const Icon(Icons.bookmark_border_rounded),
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
                            item.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const Icon(
                          Icons.star_rounded,
                          size: 15,
                          color: Color(0xFFE09F3E),
                        ),
                        const SizedBox(width: 2),
                        Text(
                          item.rating.toStringAsFixed(1),
                          style: theme.textTheme.labelMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      item.location,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                    if (item.note != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        item.note!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: brandNavy,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        SizedBox(
                          height: 30,
                          child: FilledButton.tonal(
                            onPressed: onPlanRoute,
                            style: FilledButton.styleFrom(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 10),
                              textStyle: theme.textTheme.labelSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            child: const Text('Plan Route'),
                          ),
                        ),
                        const Spacer(),
                        IconButton(
                          visualDensity: VisualDensity.compact,
                          tooltip: 'Remove',
                          onPressed: onRemove,
                          icon: Icon(
                            Icons.favorite,
                            size: 20,
                            color: Colors.redAccent,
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
