import 'package:premier_live_scores/src/features/live_scores/domain/entities/football_match.dart';
import 'package:premier_live_scores/src/features/live_scores/domain/entities/match_status.dart';

class FootballMatchModel {
  const FootballMatchModel({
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
  final String status;
  final DateTime kickoffUtc;
  final int? minute;

  factory FootballMatchModel.fromApi(Map<String, dynamic> raw) {
    final fixture = raw['fixture'] as Map<String, dynamic>? ?? {};
    final teams = raw['teams'] as Map<String, dynamic>? ?? {};
    final goals = raw['goals'] as Map<String, dynamic>? ?? {};
    final statusMap = fixture['status'] as Map<String, dynamic>? ?? {};
    return FootballMatchModel(
      id: (fixture['id'] as num?)?.toInt() ?? 0,
      homeTeam: (teams['home']?['name'] as String?) ?? 'Unknown',
      awayTeam: (teams['away']?['name'] as String?) ?? 'Unknown',
      homeScore: (goals['home'] as num?)?.toInt(),
      awayScore: (goals['away'] as num?)?.toInt(),
      status: (statusMap['short'] as String?) ?? 'NS',
      kickoffUtc: DateTime.tryParse((fixture['date'] as String?) ?? '') ??
          DateTime.now().toUtc(),
      minute: (statusMap['elapsed'] as num?)?.toInt(),
    );
  }

  FootballMatch toEntity() {
    var mappedStatus = MatchStatus.scheduled;
    if (status == '1H' ||
        status == '2H' ||
        status == 'HT' ||
        status == 'LIVE') {
      mappedStatus = MatchStatus.live;
    } else if (status == 'FT' || status == 'AET' || status == 'PEN') {
      mappedStatus = MatchStatus.finished;
    }

    return FootballMatch(
      id: id,
      homeTeam: homeTeam,
      awayTeam: awayTeam,
      homeScore: homeScore,
      awayScore: awayScore,
      status: mappedStatus,
      kickoffUtc: kickoffUtc,
      minute: minute,
    );
  }
}
