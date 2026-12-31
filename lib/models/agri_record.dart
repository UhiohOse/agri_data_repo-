class AgriRecord {
  final String id;
  final String title;
  final String cropType;
  final String location;
  final double yieldKgPerHectare;
  final String soilCondition;
  final String source;
  final DateTime recordedAt;

  const AgriRecord({
    required this.id,
    required this.title,
    required this.cropType,
    required this.location,
    required this.yieldKgPerHectare,
    required this.soilCondition,
    required this.source,
    required this.recordedAt,
  });
}
