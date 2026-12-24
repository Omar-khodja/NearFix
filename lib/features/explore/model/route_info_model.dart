class RouteInfoModel {
  const RouteInfoModel({
    required this.distance,
    required this.duration,
  });
  final String distance;
  final String duration;


  RouteInfoModel copyWith({String? distance, String? duration}) {
    return RouteInfoModel(
      distance: distance ?? this.distance,
      duration: duration ?? this.duration,
    );
  }
}
