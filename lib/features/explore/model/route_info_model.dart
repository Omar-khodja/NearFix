class RouteInfoModel {
  const RouteInfoModel({
    required this.distanceMeters,
    required this.durationSeconds,
  });
  final double distanceMeters;
  final double durationSeconds;

  factory RouteInfoModel.fromJson(Map<String, dynamic> json) {
    return RouteInfoModel(
      distanceMeters: (json["distance"] as num).toDouble(),
      durationSeconds: (json["duration"] as num).toDouble(),
    );
  }
  RouteInfoModel copyWith({double? distanceMeters, double? durationSeconds}) {
    return RouteInfoModel(
      distanceMeters: distanceMeters ?? this.distanceMeters,
      durationSeconds: durationSeconds ?? this.durationSeconds,
    );
  }
}
