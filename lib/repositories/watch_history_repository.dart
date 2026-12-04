import 'package:dio/dio.dart';

import '../core/network/api_client.dart';
import '../core/network/api_exception.dart';
import '../models/watch_history.dart';

class WatchHistoryRepository {
  WatchHistoryRepository(this._client);

  final ApiClient _client;

  Future<void> recordWatchProgress({
    required String videoId,
    String? topicId,
    required VideoWatchReport report,
  }) async {
    try {
      await _client.post(
        '/api/watch-history',
        data: {
          'videoId': videoId,
          if (topicId != null && topicId.isNotEmpty) 'topicId': topicId,
          'sessionId': report.sessionId,
          'watchedSecondsDelta': report.watchedSecondsDelta,
          'lastPositionSeconds': report.lastPositionSeconds,
          'videoDurationSeconds': report.videoDurationSeconds,
          'completed': report.completed,
        },
      );
    } on DioException catch (e) {
      throw mapDioError(e);
    }
  }
}
