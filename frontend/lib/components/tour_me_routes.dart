import 'package:flutter/material.dart';

enum TourMeRoute {
  splash('/splash'),
  intro('/intro'),
  advantage('/advantage'),
  accountCreation('/account'),
  shell('/'),
  home('/home'),
  quickSearch('/search/quick'),
  explore('/explore'),
  placeDetail('/place'),
  destinationList('/destinations'),
  featureDescription('/feature'),
  tripPlanner('/planner'),
  liveRouteTracking('/tracking'),
  profileSettings('/profile/settings'),
  leaderboard('/leaderboard'),
  safetyCenter('/safety'),
  incidentMonitor('/safety/incident'),
  guideProfile('/guide'),
  trackPeople('/track-people'),
  savedPlaces('/saved');

  const TourMeRoute(this.path);
  final String path;
}

abstract class TourMeRepository {
  Future<List>> fetchDestinations({String? category});
  Future> fetchPlaceDetail(String placeId);
  Future<void> toggleSavedPlace({
    required String itemId,
    required bool isSaved,
  });
  Stream> watchLiveRoute(String routeId);
  Future<void> triggerSosAlert({
    required String userId,
    required double lat,
    required double lng,
    required String sectorLabel,
  });
}

class TourMeNavigator {
  const TourMeNavigator._();

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    final routeName = settings.name ?? TourMeRoute.shell.path;

    return MaterialPageRoute<void>(
      settings: settings,
      builder: (_) => _PlaceholderRouteScreen(routeName: routeName),
    );
  }
}

class _PlaceholderRouteScreen extends StatelessWidget {
  const _PlaceholderRouteScreen({required this.routeName});

  final String routeName;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(routeName)),
      body: Center(
        child: Text(
          'Bind $routeName to its TourMe screen widget in app.dart.',
          style: theme.textTheme.bodyMedium,
        ),
      ),
    );
  }
}
