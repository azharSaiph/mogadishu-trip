enum ActivityCategory { breakfast, sightseeing, food, culture, nature, shopping, nightlife }

class Activity {
  const Activity({
    required this.id,
    required this.title,
    required this.startTime,
    required this.duration,
    required this.location,
    required this.imageUrl,
    required this.category,
    required this.cost,
    required this.walkingKm,
  });

  final String id;
  final String title;
  final String startTime;
  final String duration;
  final String location;
  final String imageUrl;
  final ActivityCategory category;

  /// Estimated cost in yen.
  final int cost;

  /// Walking distance from the previous stop, in kilometres.
  final double walkingKm;

  /// Example: "9:00 AM · 25m"
  String get timeLabel => '$startTime · $duration';
}
