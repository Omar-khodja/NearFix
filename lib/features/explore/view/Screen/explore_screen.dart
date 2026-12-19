import 'package:fixnear/core/controler/theme%20cubit/theme_cubit.dart';
import 'package:fixnear/core/models/shop_model.dart';
import 'package:fixnear/core/widget/primary_button.dart';
import 'package:fixnear/core/widget/secondary_button.dart';
import 'package:fixnear/features/explore/controler/explore_cubit.dart';
import 'package:fixnear/features/explore/controler/explore_cubit_state.dart';
import 'package:fixnear/features/explore/view/widget/explore_shop_card.dart';
import 'package:fixnear/features/shope/controler/Menu_cubit/menu_cubit.dart';
import 'package:fixnear/features/shope/view/Screen/review_shop.dart';
import 'package:fixnear/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';
import 'package:fixnear/core/di/service_locator.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  MapboxMap? _mapboxMap;
  PointAnnotationManager? _pointManager;
  final Map<String, ShopModel> annotationShops = {};

  @override
  initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ExploreCubit>().getCurrentLocation();
    });
  }

  Future<void> showShops(List<ShopModel>? shops) async {
    if (shops == null) {
      return;
    }
    if (_pointManager == null) return;

    await _pointManager!.deleteAll();
    final ByteData bytesStorte = await rootBundle.load('assets/store.png');
    final Uint8List imageStorte = bytesStorte.buffer.asUint8List();
    final ByteData bytesvan = await rootBundle.load('assets/van.png');
    final Uint8List imagevan = bytesvan.buffer.asUint8List();
    for (final shop in shops) {
      final annotation = await _pointManager!.create(
        PointAnnotationOptions(
          geometry: Point(coordinates: Position(shop.longitude, shop.latitude)),
          iconSize: .15,
          image: shop.shoptype == "Shop" ? imageStorte : imagevan,
        ),
      );
      annotationShops[annotation.id] = shop;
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

  bool _hasMovedToUserLocation = false;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ExploreCubit, ExploreCubitState>(
      listenWhen: (previous, current) {
        if (previous is ExploreHaveLocationsState &&
            current is ExploreHaveLocationsState) {
          return previous.currentLocation != current.currentLocation ||
              previous.shops != current.shops;
        }
        return true;
      },
      listener: (context, state) async {
        if (state is ExploreHaveLocationsState) {
          final currentLocation = state.currentLocation;

          showShops(state.shops);
          if (!_hasMovedToUserLocation) {
            _hasMovedToUserLocation = true;
            await _mapboxMap?.flyTo(
              CameraOptions(
                center: Point(
                  coordinates: Position(
                    currentLocation.longitude,
                    currentLocation.latitude,
                  ),
                ),
                zoom: 12,
              ),
              MapAnimationOptions(duration: 1000),
            );
          }
        }
      },
      builder: (context, state) => Stack(
        children: [
          Positioned.fill(
            child: BlocBuilder<ThemeCubit, ThemeMode>(
              builder: (context, state) {
                return MapWidget(
                  key: ValueKey(state),
                  styleUri: state.isDark
                      ? MapboxStyles.DARK
                      : MapboxStyles.MAPBOX_STREETS,
                  viewport: CameraViewportState(
                    center: Point(coordinates: Position(3.0420, 36.752)),
                    zoom: 12.0,
                  ),
                  onMapCreated: (mapboxMap) async {
                    _mapboxMap = mapboxMap;
                    _pointManager = await mapboxMap.annotations
                        .createPointAnnotationManager();
                    _pointManager?.tapEvents(
                      onTap: (annotation) {
                        final shop = annotationShops[annotation.id];
                        if (shop != null) {
                          final currentState = context
                              .read<ExploreCubit>()
                              .state;

                          if (currentState is ExploreHaveLocationsState) {
                            context.read<ExploreCubit>().selectedShop(
                              shop,
                              currentState.currentLocation.latitude,
                              currentState.currentLocation.longitude,
                            );
                          }
                        }
                      },
                    );

                    _enableLocationPuck(mapboxMap);
                  },
                );
              },
            ),
          ),
          Positioned(
            bottom: 8,
            right: 8,
            left: 8,
            child: Column(
              crossAxisAlignment: .end,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surfaceContainer,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: IconButton(
                    icon: Icon(
                      Icons.my_location,
                      size: 30,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    color: Theme.of(context).colorScheme.onPrimary,
                    onPressed: () {
                      context.read<ExploreCubit>().getCurrentLocation();
                    },
                  ),
                ),
                const SizedBox(height: 5),
                if (state is ExploreHaveLocationsState &&
                    state.selectedShop != null)
                  Container(
                    padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surfaceContainer,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      mainAxisAlignment: .center,
                      crossAxisAlignment: .end,
                      children: [
                        ExploreShopCard(
                          name: state.selectedShop!.shop.shopName,
                          profileImage: state.selectedShop?.shop.imageUrl,
                          subtitle: state.selectedShop!.shop.shoptype,
                          rating: state.selectedShop!.shop.ratingStars,
                          verified: state.selectedShop!.shop.voteNumber,
                          distence: state.selectedShop!.distence,
                        ),

                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: .spaceBetween,
                          children: [
                            Expanded(
                              child: SecondaryButton(
                                onPressed: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (context) => MultiBlocProvider(
                                        providers: [
                                          BlocProvider(
                                            create: (context) =>
                                                sl<MenuCubit>(),
                                          ),
                                          BlocProvider(
                                            create: (context) =>
                                                sl<ExploreCubit>(),
                                          ),
                                        ],
                                        child: ReviewShop(
                                          shop: state.selectedShop!.shop,
                                          distance:
                                              state.selectedShop!.distence,
                                          duration:
                                              state.selectedShop!.duration,
                                        ),
                                      ),
                                    ),
                                  );
                                },
                                text: AppLocalizations.of(context)!.reviewShop,
                              ),
                            ),
                            const SizedBox(width: 5),
                            Expanded(
                              child: PrimaryButton(
                                onPressed: () {
                                  context.read<ExploreCubit>().callPhone(
                                    state.selectedShop!.shop.phoneNumber,
                                  );
                                },
                                leadingicon: Icons.phone,
                                text: AppLocalizations.of(context)!
                                    .callProvider,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
