import 'dart:async';

import 'package:dart_either/dart_either.dart';
import 'package:fixnear/core/error/exceptions.dart';
import 'package:flutter/foundation.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';

class LocationService {
  const LocationService({required this.geocoding});
  final Geocoding geocoding;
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

  Future<double> distanceBetween(
    double aLat,
    double alng,
    double bLat,
    double bLng,
  ) async {
    return Geolocator.distanceBetween(alng, alng, bLat, bLng);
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
        foregroundNotificationConfig: const ForegroundNotificationConfig(
          notificationTitle: 'Tracking location',
          notificationText: 'Your location is being tracked',
          enableWakeLock: true,
        ),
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
}
