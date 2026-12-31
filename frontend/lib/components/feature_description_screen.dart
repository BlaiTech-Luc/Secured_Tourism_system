import 'package:flutter/material.dart';

class FeatureDetail {
  const FeatureDetail({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.likesCount,
    required this.commentsCount,
    this.isLiked = false,
    this.isSavedToPlan = false,
  });

  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final int likesCount;
  final int commentsCount;
  final bool isLiked;
  final bool isSavedToPlan;
}

class FeatureDescriptionScreen extends StatefulWidget {
  const FeatureDescriptionScreen({
    super.key,
    this.feature = _defaultFeature,
    this.onSaveToTripPlan,
    this.onShare,
    this.onCommentsTap,
    this.onLikeChanged,
    this.currentNavIndex = 1,
    this.onNavTap,
  });

  final FeatureDetail feature;
  final ValueChanged<FeatureDetail>? onSaveToTripPlan;
  final ValueChanged<FeatureDetail>? onShare;
  final ValueChanged<FeatureDetail>? onCommentsTap;
  final ValueChanged<bool>? onLikeChanged;
  final int currentNavIndex;
  final ValueChanged<int>? onNavTap;

  static const FeatureDetail _defaultFeature = FeatureDetail(
    id: 'feat_1',
    title: 'Feature Description',
    description:
        'Experience a well-curated coastal and highland route with scenic viewpoints, local heritage stops, and real-time trail guidance tailored for effortless exploration.',
    imageUrl: 'https://picsum.photos/seed/featuredesc/900/560',
    likesCount: 4300,
    commentsCount: 284,
  );

  @override
  State<FeatureDescriptionScreen> createState() =>
      _FeatureDescriptionScreenState();
}

class _FeatureDescriptionScreenState extends State<FeatureDescriptionScreen> {
  late bool _isLiked;
  late int _likesCount;
  late bool _isSaved;

  @override
  void initState() {
    super.initState();
    _isLiked = widget.feature.isLiked;
    _likesCount = widget.feature.likesCount;
    _isSaved = widget.feature.isSavedToPlan;
  }

  void _toggleLike() {
    setState(() {
      _isLiked = !_isLiked;
      _likesCount += _isLiked ? 1 : -1;
    });
    widget.onLikeChanged?.call(_isLiked);
  }

  void _handleSaveToPlan() {
    setState(() => _isSaved = !_isSaved);
    widget.onSaveToTripPlan?.call(widget.feature);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            _isSaved ? 'Saved to your trip plan' : 'Removed from trip plan',
          ),
        ),
      );
  }

  String _formatCount(int count) {
    if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1)}K';
    }
    return count.toString();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    const brandNavy = Color(0xFF0E3A53);
    final feature = widget.feature;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        backgroundColor: colorScheme.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        actions: [
          IconButton(
            tooltip: 'Share',
            onPressed: () => widget.onShare?.call(feature),
            icon: const Icon(Icons.share_outlined, size: 20),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Large feature image card
              ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: SizedBox(
                  height: 215,
                  child: Image.network(
                    feature.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: colorScheme.surfaceContainerHighest,
                      child: const Icon(Icons.image_outlined, size: 48),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 18),

              // Title & description
              Text(
                feature.title,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.3,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                feature.description,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 16),

              // Likes & Comments metrics row
              Row(
                children: [
                  InkWell(
                    borderRadius: BorderRadius.circular(999),
                    onTap: _toggleLike,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 4,
                      ),
                      child: Row(
                        children: [
                          Icon(
                            _isLiked ? Icons.favorite : Icons.favorite_border,
                            size: 18,
                            color: _isLiked
                                ? Colors.redAccent
                                : colorScheme.onSurfaceVariant,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            '${_formatCount(_likesCount)} Likes',
                            style: theme.textTheme.labelMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: colorScheme.onSurface,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  InkWell(
                    borderRadius: BorderRadius.circular(999),
                    onTap: () => widget.onCommentsTap?.call(feature),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 4,
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.chat_bubble_outline_rounded,
                            size: 17,
                            color: colorScheme.onSurfaceVariant,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            '${feature.commentsCount} Comments',
                            style: theme.textTheme.labelMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: colorScheme.onSurface,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              const Spacer(),

              // Primary CTA
              SizedBox(
                height: 50,
                child: FilledButton.icon(
                  onPressed: _handleSaveToPlan,
                  style: FilledButton.styleFrom(
                    backgroundColor: brandNavy,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  icon: Icon(
                    _isSaved
                        ? Icons.bookmark_added_rounded
                        : Icons.bookmark_add_outlined,
                    size: 20,
                  ),
                  label: Text(
                    _isSaved ? 'Saved to Trip Plan' : 'Save to Trip Plan',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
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
