import 'package:premier_live_scores/src/core/result/result.dart';
import 'package:premier_live_scores/src/features/live_scores/domain/entities/football_match.dart';
import 'package:premier_live_scores/src/features/live_scores/domain/repositories/live_scores_repository.dart';

class GetLiveMatches {
  const GetLiveMatches(this._repository);

  final LiveScoresRepository _repository;

  Future<Result<List<FootballMatch>>> call() => _repository.getLiveMatches();
}
