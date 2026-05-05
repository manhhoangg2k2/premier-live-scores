import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:premier_live_scores/src/core/providers/core_providers.dart';
import 'package:premier_live_scores/src/features/live_scores/presentation/live_scores_state.dart';

class LiveScoresController extends AutoDisposeNotifier<LiveScoresState>
    with WidgetsBindingObserver {
  Timer? _timer;

  @override
  LiveScoresState build() {
    WidgetsBinding.instance.addObserver(this);
    ref.onDispose(() {
      WidgetsBinding.instance.removeObserver(this);
      _timer?.cancel();
    });
    Future<void>(() async {
      await refresh();
      _startPolling();
    });
    return const LiveScoresState(isLoading: true);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive) {
      _timer?.cancel();
    } else if (state == AppLifecycleState.resumed) {
      _startPolling();
    }
  }

  Future<void> refresh() async {
    state = state.copyWith(isLoading: true, clearError: true);
    final getLiveMatches = ref.read(getLiveMatchesProvider);
    final result = await getLiveMatches();
    state = result.when(
      success: (data) => state.copyWith(
        isLoading: false,
        matches: data,
        lastUpdated: DateTime.now(),
        clearError: true,
      ),
      failure: (message) {
        if (state.matches.isNotEmpty) {
          return state.copyWith(isLoading: false, errorMessage: message);
        }
        return state.copyWith(isLoading: false, errorMessage: message);
      },
    );
  }

  void _startPolling() {
    _timer?.cancel();
    final seconds = ref.read(userPreferencesProvider).refreshIntervalSeconds;
    _timer = Timer.periodic(Duration(seconds: seconds), (_) {
      refresh();
    });
  }
}
