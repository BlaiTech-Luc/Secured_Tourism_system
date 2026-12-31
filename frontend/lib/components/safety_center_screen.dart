import 'package:flutter/material.dart';

class SafetyAlertSummary {
  const SafetyAlertSummary({
    required this.alertId,
    required this.travelerName,
    required this.headline,
    required this.details,
    required this.locationLabel,
    required this.triggeredAtLabel,
    this.isActive = true,
  });

  final String alertId;
  final String travelerName;
  final String headline;
  final String details;
  final String locationLabel;
  final String triggeredAtLabel;
  final bool isActive;
}

class SafetyCenterScreen extends StatelessWidget {
  const SafetyCenterScreen({
    super.key,
    this.alert = _defaultAlert,
    this.onLocateTraveler,
    this.onContactRangers,
    this.onShieldStatusTap,
    this.currentNavIndex = 3,
    this.onNavTap,
  });

  final SafetyAlertSummary alert;
  final ValueChanged<SafetyAlertSummary>? onLocateTraveler;
  final ValueChanged<SafetyAlertSummary>? onContactRangers;
  final VoidCallback? onShieldStatusTap;
  final int currentNavIndex;
  final ValueChanged<int>? onNavTap;

  static const SafetyAlertSummary _defaultAlert = SafetyAlertSummary(
    alertId: 'sos_01',
    travelerName: 'Alex Miller',
    headline: 'Alex Miller needs immediate attention',
    details:
        'Live emergency beacon pinged near Upper Ridge Trail. Last GPS signal verified 1 min ago.',
    locationLabel: '4.1592° N, 9.2435° E • Buea Slope',
    triggeredAtLabel: 'Just now',
  );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    const brandNavy = Color(0xFF0E3A53);
    const alertRed = Color(0xFFC64747);
    const statusGreen = Color(0xFF1F7A6E);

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
          'Safety Center',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: InkWell(
              borderRadius: BorderRadius.circular(999),
              onTap: onShieldStatusTap ?? () {},
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: statusGreen.withValues(alpha: 0.14),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.verified_user_rounded,
                  size: 18,
                  color: statusGreen,
                ),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),

              // Warning emblem
              Center(
                child: Container(
                  width: 88,
                  height: 88,
                  decoration: BoxDecoration(
                    color: alertRed.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: alertRed.withValues(alpha: 0.25),
                      width: 1.5,
                    ),
                  ),
                  child: const Icon(
                    Icons.warning_amber_rounded,
                    color: alertRed,
                    size: 44,
                  ),
                ),
              ),

              const SizedBox(height: 18),

              // SOS Alert card
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainerLowest,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: alertRed.withValues(alpha: 0.35),
                  ),
                ),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: alertRed.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.sensors_rounded,
                            size: 14,
                            color: alertRed,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'SOS ALERT TRIGGERED',
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: alertRed,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.6,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      alert.headline,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                        height: 1.25,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      alert.details,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                        height: 1.45,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: colorScheme.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.my_location_rounded,
                            size: 15,
                            color: brandNavy,
                          ),
                          const SizedBox(width: 6),
                          Flexible(
                            child: Text(
                              alert.locationLabel,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.labelSmall?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const Spacer(),

              // Primary CTA: Locate Traveler
              SizedBox(
                height: 50,
                child: FilledButton.icon(
                  onPressed: () => onLocateTraveler?.call(alert),
                  style: FilledButton.styleFrom(
                    backgroundColor: brandNavy,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  icon: const Icon(Icons.location_searching_rounded, size: 20),
                  label: const Text(
                    'Locate Traveler',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // Secondary CTA: Contact Local Rangers
              SizedBox(
                height: 50,
                child: OutlinedButton.icon(
                  onPressed: () => onContactRangers?.call(alert),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: brandNavy,
                    side: BorderSide(color: colorScheme.outlineVariant),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  icon: const Icon(Icons.support_agent_rounded, size: 20),
                  label: const Text(
                    'Contact Local Rangers',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ],
          ),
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
