import 'package:premier_live_scores/src/features/live_scores/domain/entities/football_match.dart';

class LiveScoresState {
  const LiveScoresState({
    this.isLoading = false,
    this.matches = const [],
    this.errorMessage,
    this.lastUpdated,
  });

  final bool isLoading;
  final List<FootballMatch> matches;
  final String? errorMessage;
  final DateTime? lastUpdated;

  bool get isEmpty => !isLoading && matches.isEmpty && errorMessage == null;

  LiveScoresState copyWith({
    bool? isLoading,
    List<FootballMatch>? matches,
    String? errorMessage,
    DateTime? lastUpdated,
    bool clearError = false,
  }) {
    return LiveScoresState(
      isLoading: isLoading ?? this.isLoading,
      matches: matches ?? this.matches,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }
}
