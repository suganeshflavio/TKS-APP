class VideoWatchReport {
  const VideoWatchReport({
    required this.sessionId,
    required this.watchedSecondsDelta,
    required this.lastPositionSeconds,
    required this.videoDurationSeconds,
    required this.completed,
  });

  final String sessionId;
  final int watchedSecondsDelta;
  final int lastPositionSeconds;
  final int videoDurationSeconds;
  final bool completed;
}
