import 'package:fixnear/core/models/shop_model.dart';
import 'package:fixnear/core/widget/primary_button.dart';
import 'package:fixnear/core/widget/secondary_button.dart';
import 'package:fixnear/core/widget/shop_card_info.dart';
import 'package:fixnear/core/widget/custom_expanded_tile.dart';
import 'package:fixnear/core/widget/custom_list_tile_card.dart';
import 'package:fixnear/core/widget/section_title_widget.dart';
import 'package:fixnear/features/explore/controller/explore_cubit.dart';
import 'package:fixnear/features/shop/controller/menu_cubit/menu_cubit.dart';
import 'package:fixnear/features/shop/controller/shop_cubit/shop_cubit.dart';
import 'package:fixnear/features/shop/view/widget/review_menu_widget.dart';
import 'package:fixnear/features/shop/view/widget/shop_distance_info.dart';
import 'package:fixnear/features/shop/view/widget/shop_photos_widget.dart';
import 'package:fixnear/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pie_menu/pie_menu.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ReviewShop extends StatefulWidget {
  const ReviewShop({
    super.key,
    required this.shop,
    required this.distance,
    required this.duration,
  });
  final ShopModel shop;
  final String distance;
  final String duration;
  @override
  State<ReviewShop> createState() => _ReviewShopState();
}

class _ReviewShopState extends State<ReviewShop> {
  late ShopModel shop;
  @override
  void initState() {
    super.initState();
    context.read<MenuCubit>().fetchMenu(userid: widget.shop.ownerId);
    shop = widget.shop;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context)!.shop)),
      body: PieCanvas(
        theme: PieTheme(
          buttonTheme: PieButtonTheme(
            backgroundColor: Theme.of(context).colorScheme.primary,
            iconColor: Theme.of(context).colorScheme.onPrimary,
          ),
          pointerColor: Theme.of(context).colorScheme.primary,
          overlayColor: Colors.black54,
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: ListView(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.all(Radius.circular(12)),
                  color: Theme.of(context).colorScheme.surfaceContainer,
                ),
                child: Column(
                  children: [
                    ShopCardInfo(
                      name: shop.shopName,
                      subtitle: shop.shopType,
                      profileImage: shop.imageUrl,
                      rating: shop.ratingStars,
                      verified: shop.voteNumber,
                    ),
                    const SizedBox(height: 8),
                    CustomListTileCard(
                      onTap: context.read<ShopCubit>().getAddress,
                      leadingIcon: Icons.location_on,
                      title: shop.address,
                    ),
                    const SizedBox(height: 8),
                    ShopDistanceInfo(
                      distance: widget.distance,
                      duration: widget.duration,
                      fixedCount: shop.ratingStars.toDouble(),
                    ),
                    if (widget.shop.shopImages != null &&
                        widget.shop.shopImages!.isNotEmpty)
                      ShopPhotosWidget(images: widget.shop.shopImages!),
                  ],
                ),
              ),

              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: SecondaryButton(
                      onPressed: () {},
                      text: AppLocalizations.of(context)!.sendMessage,
                      leadingIcon: Icons.chat_bubble_outline,
                      leadingIconColor: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  const SizedBox(width: 5),
                  Expanded(
                    child: PrimaryButton(
                      onPressed: () {
                        context.read<ExploreCubit>().callPhone(
                          shop.phoneNumber,
                        );
                      },
                      text: AppLocalizations.of(context)!.callProvider,
                      leadingIcon: Icons.phone,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Expanded(child: Divider(thickness: 0.5)),
                  SectionTitleWidget(
                    title: AppLocalizations.of(context)!.serviceMenu,
                  ),
                  const Expanded(child: Divider(thickness: 0.5)),
                ],
              ),
              const SizedBox(height: 8),
              BlocBuilder<MenuCubit, MenuState>(
                builder: (context, state) {
                  if (state is MenuData) {
                    return ReviewMenuWidget(menu: state.menu);
                  }
                  if (state is MenuLoading) {
                    return Skeletonizer(
                      child: Column(
                        children: List.generate(
                          3,
                          (index) => CustomExpandedTile(
                      
                            title: AppLocalizations.of(context)!.loadingMessage,
                            leadingIcon: Icons.abc,
                            children: const [],
                          ),
                        ),
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
