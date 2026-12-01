import 'package:flutter/material.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: MapWidget(
            styleUri: MapboxStyles.OUTDOORS,
            textureView: false,
            viewport: CameraViewportState(
              center: Point(coordinates: Position(3.0420, 36.752)),
              zoom: 12.0,
            ),
            onMapCreated: (mapboxMap) async {
                 final circleManager = await mapboxMap.annotations
                  .createCircleAnnotationManager();

              await circleManager.create(
                CircleAnnotationOptions(
                  geometry: Point(coordinates: Position(3.0420, 36.752)),
                  circleRadius: 8.0,
                  circleColor: 0xFF4285F4, // blue
                  circleStrokeColor: 0xFFFFFFFF, // white border
                  circleStrokeWidth: 3.0,
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
