import 'package:flutter/material.dart';

class PlaceDetail {
  const PlaceDetail({
    required this.id,
    required this.name,
    required this.location,
    required this.rating,
    required this.reviewCount,
    required this.description,
    required this.entryFee,
    required this.openingHours,
    required this.imageUrl,
    this.isFavorite = false,
    this.reviews = const [],
  });

  final String id;
  final String name;
  final String location;
  final double rating;
  final int reviewCount;
  final String description;
  final String entryFee;
  final String openingHours;
  final String imageUrl;
  final bool isFavorite;
  final List<PlaceReview> reviews;
}

class PlaceReview {
  const PlaceReview({
    required this.author,
    required this.rating,
    required this.comment,
    required this.dateLabel,
  });

  final String author;
  final double rating;
  final String comment;
  final String dateLabel;
}

class PlaceDetailScreen extends StatefulWidget {
  const PlaceDetailScreen({
    super.key,
    this.place = _defaultPlace,
    this.onBookExcursion,
    this.onShare,
    this.onFavoriteChanged,
    this.currentNavIndex = 1,
    this.onNavTap,
  });

  final PlaceDetail place;
  final ValueChanged<PlaceDetail>? onBookExcursion;
  final ValueChanged<PlaceDetail>? onShare;
  final ValueChanged<bool>? onFavoriteChanged;
  final int currentNavIndex;
  final ValueChanged<int>? onNavTap;

  static const PlaceDetail _defaultPlace = PlaceDetail(
    id: 'place_limbe_garden',
    name: 'Limbe Botanic Garden',
    location: 'Limbe, Southwest Region',
    rating: 4.8,
    reviewCount: 214,
    description:
        'Founded in 1892, this historic botanical conservation reserve sits between Mount Cameroon and the Atlantic coast. Explore rare tropical flora, riverside jungle trails, and guided heritage walks.',
    entryFee: '2,000 XAF / person',
    openingHours: '08:00 AM – 06:00 PM',
    imageUrl: 'https://picsum.photos/seed/limbegarden/900/550',
    reviews: [
      PlaceReview(
        author: 'Sarah M.',
        rating: 5.0,
        comment: 'Peaceful shaded trails and knowledgeable local guides.',
        dateLabel: '2 days ago',
      ),
      PlaceReview(
        author: 'Daniel K.',
        rating: 4.6,
        comment: 'Great morning walk—bring water and comfortable shoes.',
        dateLabel: '1 week ago',
      ),
    ],
  );

  @override
  State<PlaceDetailScreen> createState() => _PlaceDetailScreenState();
}

class _PlaceDetailScreenState extends State<PlaceDetailScreen> {
  late bool _isFavorite;
  int _selectedSegment = 0; // 0 = Overview, 1 = Reviews

  @override
  void initState() {
    super.initState();
    _isFavorite = widget.place.isFavorite;
  }

  void _toggleFavorite() {
    setState(() => _isFavorite = !_isFavorite);
    widget.onFavoriteChanged?.call(_isFavorite);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    const brandNavy = Color(0xFF0E3A53);
    final place = widget.place;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
                children: [
                  // Hero card with top action buttons
                  SizedBox(
                    height: 210,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(18),
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          Image.network(
                            place.imageUrl,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(
                              color: colorScheme.surfaceContainerHighest,
                              child: const Icon(
                                Icons.park_outlined,
                                size: 48,
                              ),
                            ),
                          ),
                          Positioned(
                            top: 10,
                            left: 10,
                            right: 10,
                            child: Row(
                              children: [
                                _OverlayCircleButton(
                                  icon: Icons.arrow_back_ios_new_rounded,
                                  onTap: () =>
                                      Navigator.of(context).maybePop(),
                                ),
                                const Spacer(),
                                _OverlayCircleButton(
                                  icon: Icons.share_outlined,
                                  onTap: () => widget.onShare?.call(place),
                                ),
                                const SizedBox(width: 8),
                                _OverlayCircleButton(
                                  icon: _isFavorite
                                      ? Icons.favorite
                                      : Icons.favorite_border,
                                  iconColor: _isFavorite
                                      ? Colors.redAccent
                                      : Colors.white,
                                  onTap: _toggleFavorite,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Title, location & rating
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              place.name,
                              style: theme.textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.w800,
                                letterSpacing: -0.3,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                Icon(
                                  Icons.location_on_outlined,
                                  size: 16,
                                  color: colorScheme.onSurfaceVariant,
                                ),
                                const SizedBox(width: 4),
                                Expanded(
                                  child: Text(
                                    place.location,
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: colorScheme.onSurfaceVariant,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE09F3E).withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.star_rounded,
                              size: 18,
                              color: Color(0xFFE09F3E),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              place.rating.toStringAsFixed(1),
                              style: theme.textTheme.labelLarge?.copyWith(
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Overview / Reviews switcher
                  SegmentedButton<int>(
                    segments: [
                      const ButtonSegment(
                        value: 0,
                        label: Text('Overview'),
                      ),
                      ButtonSegment(
                        value: 1,
                        label: Text('Reviews (${place.reviewCount})'),
                      ),
                    ],
                    selected: {_selectedSegment},
                    onSelectionChanged: (selection) {
                      setState(() => _selectedSegment = selection.first);
                    },
                    showSelectedIcon: false,
                  ),

                  const SizedBox(height: 16),

                  if (_selectedSegment == 0) ...[
                    Text(
                      place.description,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 18),
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: colorScheme.surfaceContainerLowest,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: colorScheme.outlineVariant),
                      ),
                      child: Column(
                        children: [
                          _InfoKeyValueRow(
                            icon: Icons.confirmation_number_outlined,
                            label: 'Entry Fee',
                            value: place.entryFee,
                          ),
                          Divider(
                            height: 20,
                            color: colorScheme.outlineVariant,
                          ),
                          _InfoKeyValueRow(
                            icon: Icons.schedule_outlined,
                            label: 'Opening Hours',
                            value: place.openingHours,
                          ),
                        ],
                      ),
                    ),
                  ] else ...[
                    if (place.reviews.isEmpty)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        child: Text(
                          'No reviews yet.',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      )
                    else
                      ...place.reviews.map(
                        (review) => Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: colorScheme.surfaceContainerLowest,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: colorScheme.outlineVariant,
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    review.author,
                                    style: theme.textTheme.titleSmall?.copyWith(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const Spacer(),
                                  const Icon(
                                    Icons.star_rounded,
                                    size: 16,
                                    color: Color(0xFFE09F3E),
                                  ),
                                  const SizedBox(width: 2),
                                  Text(
                                    review.rating.toStringAsFixed(1),
                                    style: theme.textTheme.labelMedium?.copyWith(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(
                                review.comment,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                review.dateLabel,
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ],
              ),
            ),

            // Bottom primary CTA
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 14),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: FilledButton(
                  onPressed: () => widget.onBookExcursion?.call(place),
                  style: FilledButton.styleFrom(
                    backgroundColor: brandNavy,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text(
                    'Book Excursion',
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

class _OverlayCircleButton extends StatelessWidget {
  const _OverlayCircleButton({
    required this.icon,
    required this.onTap,
    this.iconColor = Colors.white,
  });

  final IconData icon;
  final VoidCallback onTap;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black.withValues(alpha: 0.45),
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(9),
          child: Icon(icon, size: 18, color: iconColor),
        ),
      ),
    );
  }
}

class _InfoKeyValueRow extends StatelessWidget {
  const _InfoKeyValueRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Row(
      children: [
        Icon(icon, size: 18, color: colorScheme.primary),
        const SizedBox(width: 8),
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: theme.textTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}
