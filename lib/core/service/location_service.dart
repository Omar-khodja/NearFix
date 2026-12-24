import 'dart:async';

import 'package:dart_either/dart_either.dart';
import 'package:dio/dio.dart';
import 'package:fixnear/core/error/applogger.dart';
import 'package:fixnear/core/error/exceptions.dart';
import 'package:fixnear/features/explore/model/route_info_model.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:url_launcher/url_launcher.dart';

class LocationService {
  const LocationService({required this.geocoding, required this.dio});
  final Geocoding geocoding;
  final Dio dio;
  static StreamSubscription<Position>? _locationSubscription;
  static const _interval = Duration(seconds: 5);

  Future<void> _checkLocationPermission() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw LocationServiceDisabled();
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw LocationPermissionDeniedException();
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw LocationPermissionDeniedForeverException();
    }
  }

  Future<Either<Object, Position>> determinePosition() async {
    try {
      await _checkLocationPermission();
      return Right(await Geolocator.getCurrentPosition());
    } catch (e) {
      return Left(e);
    }
  }

  Future<String> getCityName(double latitude, double longitude) async {
    final List<Placemark> placemarks = await geocoding.placemarkFromCoordinates(
      latitude,
      longitude,
    );
    final place = placemarks.first;
    return "${place.administrativeArea} ${place.street}";
  }

  Future<void> startTracking({
    required void Function(Position position) onUpdate,
    void Function(Object error)? onError,
  }) async {
    try {
      await _checkLocationPermission();
      await stopTracking(); // avoid two listeners at once

      DateTime? last;

      Geolocator.getPositionStream(locationSettings: _settings).listen((
        position,
      ) {
        // iOS has no interval setting, so throttle here
        final now = DateTime.now();
        if (last == null ||
            now.difference(last!) >= _interval - const Duration(seconds: 1)) {
          last = now;
          onUpdate(position);
        }
      }, onError: (Object e) => onError?.call(e));
    } catch (e) {
      rethrow;
    }
  }

  Future<void> stopTracking() async {
    await _locationSubscription?.cancel();
    _locationSubscription = null;
  }

  LocationSettings get _settings {
    if (defaultTargetPlatform == TargetPlatform.android) {
      return AndroidSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 0,
        intervalDuration: _interval,
     
      );
    }
    return AppleSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: 0,
      allowBackgroundLocationUpdates: true,
      showBackgroundLocationIndicator: true,
      pauseLocationUpdatesAutomatically: false,
    );
  }

  Future<String> distanceBetween(
    double aLat,
    double alng,
    double bLat,
    double bLng,
  ) async {
    try {
      final distance = Geolocator.distanceBetween(aLat, alng, bLat, bLng);

      return _distanceConvertor(distance);
    } catch (e) {
      AppLogger.e(e.toString());
      return e.toString();
    }
  }

  Future<RouteInfoModel> getDistance({
    required double userLng,
    required double userLat,
    required double shopLng,
    required double shopLat,
  }) async {
    try {
      final accessToken = dotenv.env['MAPBOX_ACCESS_TOKEN']!;
      final response = await dio.get(
        'https://api.mapbox.com/directions/v5/mapbox/driving/'
        '$userLng,$userLat;$shopLng,$shopLat',
        queryParameters: {'access_token': accessToken, 'overview': 'false'},
      );
      final json = response.data['routes'][0];
      final distanceMeters = (json["distance"] as num).toDouble();
      final durationSeconds = (json["duration"] as num).toDouble();
      RouteInfoModel rout = RouteInfoModel(
        distance: _distanceConvertor(distanceMeters),
        duration: _timeConvertor(durationSeconds),
      );

      return rout;
    } catch (e) {
      rethrow;
    }
  }

  String _distanceConvertor(double distance) {
    if (distance < 1000) return "${distance.toStringAsFixed(1)} m";

    final km = distance / 1000;

    return "${km.toStringAsFixed(1)} Km";
  }

  String _timeConvertor(double time) {
    final min = time / 60;
    if (min < 60) return "${min.toStringAsFixed(0)} min";

    final h = min / 60;

    return "${h.toStringAsFixed(2)} h";
  }


Future<void> getDirections({
    required double clientLat,
    required double clientLng,
  }) async {
    final Uri url = Uri.parse(
      'https://www.google.com/maps/dir/?api=1'
      '&destination=$clientLat,$clientLng'
      '&travelmode=driving'
      '&dir_action=navigate',
    );

    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not open Google Maps');
    }
  }
}
