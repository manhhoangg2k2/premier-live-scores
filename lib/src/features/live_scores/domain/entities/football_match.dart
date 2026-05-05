import 'package:premier_live_scores/src/features/live_scores/domain/entities/match_status.dart';

class FootballMatch {
  const FootballMatch({
    required this.id,
    required this.homeTeam,
    required this.awayTeam,
    required this.homeScore,
    required this.awayScore,
    required this.status,
    required this.kickoffUtc,
    this.minute,
  });

  final int id;
  final String homeTeam;
  final String awayTeam;
  final int? homeScore;
  final int? awayScore;
  final MatchStatus status;
  final DateTime kickoffUtc;
  final int? minute;
}
