import 'package:fixnear/core/di/service_locator.dart';
import 'package:fixnear/core/widget/primary_button.dart';
import 'package:fixnear/core/widget/secondary_button.dart';
import 'package:fixnear/features/auth/controller/auth_cubit/auth_cubit.dart';
import 'package:fixnear/features/auth/controller/auth_cubit/auth_cubit_state.dart';
import 'package:fixnear/features/explore/controller/explore_cubit.dart';
import 'package:fixnear/features/explore/model/selected_shop_model.dart';
import 'package:fixnear/features/explore/view/widget/explore_shop_card.dart';
import 'package:fixnear/features/notification/model/notification_request_model.dart';
import 'package:fixnear/features/shop/controller/menu_cubit/menu_cubit.dart';
import 'package:fixnear/features/shop/controller/shop_cubit/shop_cubit.dart';
import 'package:fixnear/features/shop/view/screen/review_shop.dart';
import 'package:fixnear/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';

class ExploreProviderCard extends StatelessWidget {
  const ExploreProviderCard({
    super.key,
    required this.selectedShop,
    required this.currentLocation,
  });
  final SelectedShopModel selectedShop;
  final Position currentLocation;

  void sendRequest(BuildContext context) {
    final authState = context.read<AuthCubit>().state;
    if (authState is AuthenticatedState) {
      context.read<ExploreCubit>().sendRequest(
        selectedShop.shop.id,
        NotificationRequestModel(
          phoneNumber: authState.user.phoneNumber,
          fullName: authState.user.fullName,
          userid: authState.user.uid!,
          requestDate: DateTime.now(),
          lat: currentLocation.latitude,
          lon: currentLocation.longitude,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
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
            name: selectedShop.shop.shopName,
            profileImage: selectedShop.shop.imageUrl,
            subtitle: selectedShop.shop.shopType,
            rating: selectedShop.shop.ratingStars,
            verified: selectedShop.shop.voteNumber,
            distance: selectedShop.distance,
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
                            BlocProvider(create: (context) => sl<MenuCubit>()),
                            BlocProvider(
                              create: (context) => sl<ExploreCubit>(),
                            ),
                              BlocProvider(
                              create: (context) => sl<ShopCubit>(),
                            ),
                          ],
                          child: ReviewShop(
                            shop: selectedShop.shop,
                            distance: selectedShop.distance,
                            duration: selectedShop.duration,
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
                      selectedShop.shop.phoneNumber,
                    );
                  },
                  leadingIcon: Icons.phone,
                  text: AppLocalizations.of(context)!.callProvider,
                ),
              ),
            ],
          ),
          SecondaryButton(
            onPressed: selectedShop.state ? null : () => sendRequest(context),
            text: selectedShop.state
                ? AppLocalizations.of(context)!.received
                : AppLocalizations.of(context)!.sendRequest,
          ),
        ],
      ),
    );
  }
}
