import 'package:premier_live_scores/src/core/result/result.dart';
import 'package:premier_live_scores/src/features/live_scores/domain/entities/football_match.dart';

abstract class LiveScoresRepository {
  Future<Result<List<FootballMatch>>> getLiveMatches();
  Future<Result<FootballMatch>> getMatchDetail(int matchId);
}
