import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:premier_live_scores/src/features/live_scores/presentation/live_scores_screen.dart';
import 'package:premier_live_scores/src/features/live_scores/presentation/match_detail_screen.dart';
import 'package:premier_live_scores/src/features/settings/presentation/settings_screen.dart';

class AppRouter {
  static GoRouter create(Ref ref) {
    return GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (_, __) => const LiveScoresScreen(),
        ),
        GoRoute(
          path: '/settings',
          builder: (_, __) => const SettingsScreen(),
        ),
        GoRoute(
          path: '/match/:id',
          builder: (_, state) => MatchDetailScreen(
            matchId: int.tryParse(state.params['id'] ?? '') ?? 0,
          ),
        ),
      ],
    );
  }
}
