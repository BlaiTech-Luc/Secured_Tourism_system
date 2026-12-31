import 'package:flutter/material.dart';

class UserProfileSummary {
  const UserProfileSummary({
    required this.name,
    required this.handle,
    required this.badgeLabel,
    this.avatarUrl,
    this.emergencyBeaconActive = true,
  });

  final String name;
  final String handle;
  final String badgeLabel;
  final String? avatarUrl;
  final bool emergencyBeaconActive;
}

class ProfileSettingsScreen extends StatefulWidget {
  const ProfileSettingsScreen({
    super.key,
    this.profile = _defaultProfile,
    this.onViewActivity,
    this.onLeaderboardTap,
    this.onSecurityPrivacyTap,
    this.onSavedPlacesTap,
    this.onVisitHistoryTap,
    this.onEmergencyBeaconChanged,
    this.onEmergencyCenterTap,
    this.currentNavIndex = 3,
    this.onNavTap,
  });

  final UserProfileSummary profile;
  final VoidCallback? onViewActivity;
  final VoidCallback? onLeaderboardTap;
  final VoidCallback? onSecurityPrivacyTap;
  final VoidCallback? onSavedPlacesTap;
  final VoidCallback? onVisitHistoryTap;
  final ValueChanged<bool>? onEmergencyBeaconChanged;
  final VoidCallback? onEmergencyCenterTap;
  final int currentNavIndex;
  final ValueChanged<int>? onNavTap;

  static const UserProfileSummary _defaultProfile = UserProfileSummary(
    name: 'Alex Miller',
    handle: '@alex.explorer • Yaoundé',
    badgeLabel: 'Trailblazer Tier',
    emergencyBeaconActive: true,
  );

  @override
  State<ProfileSettingsScreen> createState() => _ProfileSettingsScreenState();
}

class _ProfileSettingsScreenState extends State<ProfileSettingsScreen> {
  late bool _beaconActive;

  @override
  void initState() {
    super.initState();
    _beaconActive = widget.profile.emergencyBeaconActive;
  }

  void _toggleBeacon(bool value) {
    setState(() => _beaconActive = value);
    widget.onEmergencyBeaconChanged?.call(value);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    const brandNavy = Color(0xFF0E3A53);
    const alertRed = Color(0xFFC64747);
    final profile = widget.profile;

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
          'Profile & Settings',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            // User avatar header card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerLowest,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: colorScheme.outlineVariant),
              ),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 34,
                    backgroundColor: brandNavy.withValues(alpha: 0.1),
                    backgroundImage: profile.avatarUrl != null
                        ? NetworkImage(profile.avatarUrl!)
                        : null,
                    child: profile.avatarUrl == null
                        ? const Icon(
                            Icons.person_outline_rounded,
                            size: 34,
                            color: brandNavy,
                          )
                        : null,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    profile.name,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    profile.handle,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: brandNavy.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      profile.badgeLabel,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: brandNavy,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Account & Explorer options
            Container(
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerLowest,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: colorScheme.outlineVariant),
              ),
              child: Column(
                children: [
                  _SettingsOptionTile(
                    icon: Icons.insights_rounded,
                    title: 'View Activity',
                    onTap: widget.onViewActivity ?? () {},
                  ),
                  Divider(height: 1, color: colorScheme.outlineVariant),
                  _SettingsOptionTile(
                    icon: Icons.emoji_events_outlined,
                    title: 'Leaderboard',
                    onTap: widget.onLeaderboardTap ?? () {},
                  ),
                  Divider(height: 1, color: colorScheme.outlineVariant),
                  _SettingsOptionTile(
                    icon: Icons.shield_outlined,
                    title: 'Security & Privacy',
                    onTap: widget.onSecurityPrivacyTap ?? () {},
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Quick Navigation section
            Text(
              'Quick Navigation',
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: _QuickNavCard(
                    icon: Icons.bookmark_border_rounded,
                    label: 'Saved Places',
                    onTap: widget.onSavedPlacesTap ?? () {},
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _QuickNavCard(
                    icon: Icons.history_rounded,
                    label: 'Visit History',
                    onTap: widget.onVisitHistoryTap ?? () {},
                  ),
                ),
              ],
            ),

            const SizedBox(height: 18),

            // Emergency Beacon status card
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: alertRed.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: alertRed.withValues(alpha: 0.35),
                ),
              ),
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: widget.onEmergencyCenterTap ?? () {},
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: alertRed.withValues(alpha: 0.14),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.emergency_share_rounded,
                        color: alertRed,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _beaconActive
                                ? 'Emergency Beacon Active'
                                : 'Emergency Beacon Paused',
                            style: theme.textTheme.titleSmall?.copyWith(
                              color: alertRed,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Live location sharing with trusted contacts',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Switch.adaptive(
                      value: _beaconActive,
                      activeTrackColor: alertRed,
                      onChanged: _toggleBeacon,
                    ),
                  ],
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

class _SettingsOptionTile extends StatelessWidget {
  const _SettingsOptionTile({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return ListTile(
      onTap: onTap,
      leading: Icon(icon, size: 20, color: colorScheme.primary),
      title: Text(
        title,
        style: theme.textTheme.bodyMedium?.copyWith(
          fontWeight: FontWeight.w600,
        ),
      ),
      trailing: Icon(
        Icons.chevron_right_rounded,
        size: 20,
        color: colorScheme.onSurfaceVariant,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
    );
  }
}

class _QuickNavCard extends StatelessWidget {
  const _QuickNavCard({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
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
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: colorScheme.outlineVariant),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          child: Row(
            children: [
              Icon(icon, size: 20, color: colorScheme.primary),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
