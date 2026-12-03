class OcppTimelineItem {
  const OcppTimelineItem({
    required this.title,
    required this.subtitle,
    required this.timestamp,
    this.details = const [],
  });

  final String title;
  final String subtitle;
  final DateTime timestamp;
  final List<String> details;
}
