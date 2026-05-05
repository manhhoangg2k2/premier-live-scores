import 'package:premier_live_scores/src/core/result/result.dart';
import 'package:premier_live_scores/src/features/live_scores/data/datasources/live_scores_remote_data_source.dart';
import 'package:premier_live_scores/src/features/live_scores/domain/entities/football_match.dart';
import 'package:premier_live_scores/src/features/live_scores/domain/repositories/live_scores_repository.dart';

class LiveScoresRepositoryImpl implements LiveScoresRepository {
  const LiveScoresRepositoryImpl(this._remoteDataSource);

  final LiveScoresRemoteDataSource _remoteDataSource;

  @override
  Future<Result<List<FootballMatch>>> getLiveMatches() async {
    try {
      final models = await _remoteDataSource.getLiveMatches();
      return Success(
          models.map((model) => model.toEntity()).toList(growable: false));
    } catch (_) {
      return const FailureResult('Could not load live scores');
    }
  }

  @override
  Future<Result<FootballMatch>> getMatchDetail(int matchId) async {
    final result = await getLiveMatches();
    return result.when(
      success: (matches) {
        FootballMatch? match;
        for (final item in matches) {
          if (item.id == matchId) {
            match = item;
            break;
          }
        }
        if (match == null) {
          return const FailureResult<FootballMatch>('Match not found');
        }
        return Success(match);
      },
      failure: (message) => FailureResult<FootballMatch>(message),
    );
  }
}
