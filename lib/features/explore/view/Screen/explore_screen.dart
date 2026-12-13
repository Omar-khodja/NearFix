import 'dart:typed_data';

import 'package:fixnear/core/models/shop_model.dart';
import 'package:fixnear/features/explore/controler/explore_cubit.dart';
import 'package:fixnear/features/explore/controler/explore_cubit_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  MapboxMap? _mapboxMap;
  PointAnnotationManager? _pointManager;

  @override
  initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ExploreCubit>().getCurrentLocation();
    });
  }

  Future<void> showShops(List<ShopModel> shops) async {
    if (_pointManager == null) return;

    await _pointManager!.deleteAll();
    final ByteData bytesStorte = await rootBundle.load('assets/store.png');
    final Uint8List imageStorte = bytesStorte.buffer.asUint8List();
    final ByteData bytesvan = await rootBundle.load('assets/van.png');
    final Uint8List imagevan = bytesvan.buffer.asUint8List();
    for (final shop in shops) {
      await _pointManager!.create(
        PointAnnotationOptions(
          geometry: Point(coordinates: Position(shop.longitude, shop.latitude)),
          iconSize: .15,
          image: shop.shoptype == "Shop" ? imageStorte : imagevan,
        ),
      );
    }
  }

  Future<void> _enableLocationPuck(MapboxMap map) async {
    await map.location.updateSettings(
      LocationComponentSettings(
        enabled: true,
        pulsingEnabled: true,
        pulsingColor: 0xFF4285F4,
        puckBearingEnabled: true,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ExploreCubit, ExploreCubitState>(
      listener: (context, state) async {
        if (state is ExploreErrorState) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                state.errorMessage,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              backgroundColor: Colors.red,
            ),
          );
        }
        if (state is ExploreHaveLocationsState) {
          await _mapboxMap?.flyTo(
            CameraOptions(
              center: Point(
                coordinates: Position(
                  state.currentLocation.longitude,
                  state.currentLocation.latitude,
                ),
              ),
              zoom: 15,
            ),
            MapAnimationOptions(duration: 1000),
          );
          showShops(state.shops!);
        }
      },
      child: Stack(
        children: [
          Positioned.fill(
            child: MapWidget(
              styleUri: MapboxStyles.STANDARD,
              viewport: CameraViewportState(
                center: Point(coordinates: Position(3.0420, 36.752)),
                zoom: 12.0,
              ),
              onMapCreated: (mapboxMap) async {
                _mapboxMap = mapboxMap;
                _pointManager = await mapboxMap.annotations
                    .createPointAnnotationManager();

                _enableLocationPuck(mapboxMap);
              },
            ),
          ),
          Positioned(
            bottom: 16,
            right: 16,
            child: IconButton(
              icon: const Icon(Icons.my_location, size: 40),
              color: Theme.of(context).colorScheme.onPrimary,
              onPressed: () {
                context.read<ExploreCubit>().getCurrentLocation();
              },
            ),
          ),
        ],
      ),
    );
  }
}
