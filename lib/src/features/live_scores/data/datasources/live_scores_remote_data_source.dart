import 'package:premier_live_scores/src/core/network/api_client.dart';
import 'package:premier_live_scores/src/features/live_scores/data/models/football_match_model.dart';

class LiveScoresRemoteDataSource {
  const LiveScoresRemoteDataSource(this._apiClient);

  final ApiClient _apiClient;

  Future<List<FootballMatchModel>> getLiveMatches() async {
    final response = await _apiClient.get(
      '/fixtures',
      queryParameters: <String, dynamic>{
        'league': 39,
        'season': DateTime.now().year,
      },
    );
    final items = (response.data['response'] as List<dynamic>? ?? [])
        .whereType<Map<String, dynamic>>();
    return items.map(FootballMatchModel.fromApi).toList(growable: false);
  }
}
