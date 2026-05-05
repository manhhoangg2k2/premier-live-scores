import 'package:flutter_test/flutter_test.dart';
import 'package:premier_live_scores/src/features/live_scores/data/models/football_match_model.dart';
import 'package:premier_live_scores/src/features/live_scores/domain/entities/match_status.dart';

void main() {
  test('maps live status correctly', () {
    final model = FootballMatchModel.fromApi({
      'fixture': {
        'id': 1,
        'date': '2026-05-05T12:00:00Z',
        'status': {'short': '1H', 'elapsed': 15}
      },
      'teams': {
        'home': {'name': 'Team A'},
        'away': {'name': 'Team B'}
      },
      'goals': {'home': 1, 'away': 0}
    });

    final entity = model.toEntity();

    expect(entity.status, MatchStatus.live);
    expect(entity.homeTeam, 'Team A');
    expect(entity.awayScore, 0);
  });
}
