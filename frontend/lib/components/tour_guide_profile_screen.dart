import 'package:flutter/material.dart';

class GuideTourPackage {
  const GuideTourPackage({
    required this.id,
    required this.title,
    required this.durationLabel,
    required this.priceLabel,
    required this.rating,
  });

  final String id;
  final String title;
  final String durationLabel;
  final String priceLabel;
  final double rating;
}

class TourGuideProfile {
  const TourGuideProfile({
    required this.id,
    required this.name,
    required this.roleTitle,
    required this.location,
    required this.bio,
    required this.rating,
    required this.reviewCount,
    required this.toursCompleted,
    required this.languages,
    required this.specialties,
    required this.packages,
    this.avatarUrl,
    this.isVerified = true,
  });

  final String id;
  final String name;
  final String roleTitle;
  final String location;
  final String bio;
  final double rating;
  final int reviewCount;
  final int toursCompleted;
  final List<String> languages;
  final List<String> specialties;
  final List<GuideTourPackage> packages;
  final String? avatarUrl;
  final bool isVerified;
}

class TourGuideProfileScreen extends StatelessWidget {
  const TourGuideProfileScreen({
    super.key,
    this.guide = _defaultGuide,
    this.onBookTour,
    this.onMessageGuide,
    this.onPackageTap,
    this.onShareTap,
    this.currentNavIndex = 1,
    this.onNavTap,
  });

  final TourGuideProfile guide;
  final ValueChanged<TourGuideProfile>? onBookTour;
  final ValueChanged<TourGuideProfile>? onMessageGuide;
  final ValueChanged<GuideTourPackage>? onPackageTap;
  final ValueChanged<TourGuideProfile>? onShareTap;
  final int currentNavIndex;
  final ValueChanged<int>? onNavTap;

  static const TourGuideProfile _defaultGuide = TourGuideProfile(
    id: 'guide_1',
    name: 'Emmanuel Ndi',
    roleTitle: 'Certified Eco & Heritage Guide',
    location: 'Limbe & Buea, Cameroon',
    bio:
        '8+ years guiding coastal botanical walks, volcanic ridge treks on Mount Cameroon, and cultural heritage routes with certified wilderness first-aid training.',
    rating: 4.9,
    reviewCount: 142,
    toursCompleted: 310,
    languages: ['English', 'French', 'Pidgin'],
    specialties: ['Mountain Treks', 'Botany & Wildlife', 'Cultural History'],
    packages: [
      GuideTourPackage(
        id: 'pkg_1',
        title: 'Botanic Garden & Coastal Heritage Walk',
        durationLabel: '3 hrs • Small group',
        priceLabel: '12,000 XAF',
        rating: 4.9,
      ),
      GuideTourPackage(
        id: 'pkg_2',
        title: 'Mount Cameroon Lower Slope Hike',
        durationLabel: '6 hrs • Guided trail',
        priceLabel: '25,000 XAF',
        rating: 4.8,
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    const brandNavy = Color(0xFF0E3A53);
    const accentTeal = Color(0xFF1F7A6E);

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
          'Guide Profile',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'Share profile',
            onPressed: () => onShareTap?.call(guide),
            icon: const Icon(Icons.share_outlined, size: 20),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
                children: [
                  // Guide identity card
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: colorScheme.surfaceContainerLowest,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: colorScheme.outlineVariant),
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 32,
                              backgroundColor:
                                  brandNavy.withValues(alpha: 0.12),
                              backgroundImage: guide.avatarUrl != null
                                  ? NetworkImage(guide.avatarUrl!)
                                  : null,
                              child: guide.avatarUrl == null
                                  ? const Icon(
                                      Icons.hiking_rounded,
                                      size: 30,
                                      color: brandNavy,
                                    )
                                  : null,
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Flexible(
                                        child: Text(
                                          guide.name,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: theme.textTheme.titleMedium
                                              ?.copyWith(
                                            fontWeight: FontWeight.w800,
                                          ),
                                        ),
                                      ),
                                      if (guide.isVerified) ...[
                                        const SizedBox(width: 6),
                                        const Icon(
                                          Icons.verified_rounded,
                                          size: 18,
                                          color: accentTeal,
                                        ),
                                      ],
                                    ],
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    guide.roleTitle,
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: colorScheme.onSurfaceVariant,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.location_on_outlined,
                                        size: 14,
                                        color: colorScheme.onSurfaceVariant,
                                      ),
                                      const SizedBox(width: 3),
                                      Expanded(
                                        child: Text(
                                          guide.location,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: theme.textTheme.labelSmall
                                              ?.copyWith(
                                            color: colorScheme.onSurfaceVariant,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        Divider(
                          height: 24,
                          color: colorScheme.outlineVariant,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _GuideStatColumn(
                              value: guide.rating.toStringAsFixed(1),
                              label: '${guide.reviewCount} reviews',
                              icon: Icons.star_rounded,
                              iconColor: const Color(0xFFE09F3E),
                            ),
                            _GuideStatColumn(
                              value: '${guide.toursCompleted}+',
                              label: 'Tours led',
                            ),
                            _GuideStatColumn(
                              value: guide.languages.join(', '),
                              label: 'Languages',
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Bio
                  Text(
                    'About',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    guide.bio,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                      height: 1.45,
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Specialties
                  Text(
                    'Specialties',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: guide.specialties
                        .map(
                          (tag) => Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: brandNavy.withValues(alpha: 0.08),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              tag,
                              style: theme.textTheme.labelMedium?.copyWith(
                                color: brandNavy,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        )
                        .toList(),
                  ),

                  const SizedBox(height: 18),

                  // Featured Tours
                  Text(
                    'Featured Tours',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),
                  ...guide.packages.map(
                    (pkg) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Card(
                        margin: EdgeInsets.zero,
                        elevation: 0,
                        color: colorScheme.surfaceContainerLowest,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                          side: BorderSide(color: colorScheme.outlineVariant),
                        ),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(14),
                          onTap: () => onPackageTap?.call(pkg),
                          child: Padding(
                            padding: const EdgeInsets.all(14),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        pkg.title,
                                        style: theme.textTheme.titleSmall
                                            ?.copyWith(
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        pkg.durationLabel,
                                        style: theme.textTheme.bodySmall
                                            ?.copyWith(
                                          color: colorScheme.onSurfaceVariant,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      pkg.priceLabel,
                                      style:
                                          theme.textTheme.labelLarge?.copyWith(
                                        color: brandNavy,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                    const SizedBox(height: 3),
                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        const Icon(
                                          Icons.star_rounded,
                                          size: 15,
                                          color: Color(0xFFE09F3E),
                                        ),
                                        const SizedBox(width: 2),
                                        Text(
                                          pkg.rating.toStringAsFixed(1),
                                          style: theme.textTheme.labelSmall
                                              ?.copyWith(
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Bottom Booking & Message CTAs
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 14),
              child: Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 50,
                      child: FilledButton(
                        onPressed: () => onBookTour?.call(guide),
                        style: FilledButton.styleFrom(
                          backgroundColor: brandNavy,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: const Text(
                          'Book Private Tour',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  SizedBox(
                    width: 50,
                    height: 50,
                    child: OutlinedButton(
                      onPressed: () => onMessageGuide?.call(guide),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: brandNavy,
                        padding: EdgeInsets.zero,
                        side: BorderSide(color: colorScheme.outlineVariant),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: const Icon(Icons.chat_bubble_outline_rounded,
                          size: 20),
                    ),
                  ),
                ],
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

class _GuideStatColumn extends StatelessWidget {
  const _GuideStatColumn({
    required this.value,
    required this.label,
    this.icon,
    this.iconColor,
  });

  final String value;
  final String label;
  final IconData? icon;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 16, color: iconColor),
              const SizedBox(width: 3),
            ],
            Text(
              value,
              style: theme.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: theme.textTheme.labelSmall?.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
