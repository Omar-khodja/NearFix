
import 'package:dart_either/dart_either.dart';
import 'package:fixnear/core/error/exceptions.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

class LocationService {
  const new({required this.geocoding});
  final Geocoding geocoding;
  Future<Either<Exception, Position>> determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Test if location services are enabled.
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      // Location services are not enabled don't continue
      // accessing the position and request users of the
      // App to enable the location services.
      return Left(LocationServiceDisabled());
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        // Permissions are denied, next time you could try
        // requesting permissions again (this is also where
        // Android's shouldShowRequestPermissionRationale
        // returned true. According to Android guidelines
        // your App should show an explanatory UI now.
        return Left(LocationPermissionDeniedException());
      }
    }

    if (permission == LocationPermission.deniedForever) {
      // Permissions are denied forever, handle appropriately.
      return Left(LocationPermissionDeniedForeverException());
    }

    // When we reach here, permissions are granted and we can
    // continue accessing the position of the device.
    return Right(await Geolocator.getCurrentPosition());
  }

  Future<String> getCityName(double latitude, double longitude) async {
    final List<Placemark> placemarks = await geocoding.placemarkFromCoordinates(
      latitude,
      longitude,
    );
    final place = placemarks.first;
    return "${place.administrativeArea} ${place.street}" ;
  }
}
