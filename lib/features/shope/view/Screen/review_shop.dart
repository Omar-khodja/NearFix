import 'package:fixnear/core/models/shop_model.dart';
import 'package:fixnear/core/widget/primary_button.dart';
import 'package:fixnear/core/widget/secondary_button.dart';
import 'package:fixnear/core/widget/shope_card_info.dart';
import 'package:fixnear/features/explore/controler/explore_cubit.dart';
import 'package:fixnear/features/profile/view/widget/custom_expended_tail.dart';
import 'package:fixnear/features/profile/view/widget/custom_listtail_card.dart';
import 'package:fixnear/features/profile/view/widget/section_title_widget.dart';
import 'package:fixnear/features/shope/controler/Menu_cubit/menu_cubit.dart';
import 'package:fixnear/features/shope/controler/shop_cubit/shop_cubit.dart';
import 'package:fixnear/features/shope/view/widget/review_menu_widget.dart';
import 'package:fixnear/features/shope/view/widget/shop_distence_info.dart';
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
    context.read<MenuCubit>().featchMenu(userid: widget.shop.ownerId);
    shop = widget.shop;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context)!.shope)),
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
                    ShopeCardInfo(
                      name: shop.shopName,
                      subtitle: shop.shoptype,
                      profileImage: shop.imageUrl,
                      rating: shop.ratingStars,
                      verified: shop.voteNumber,
                    ),
                    const SizedBox(height: 8),
                    CustomListtailCard(
                      onTap: context.read<ShopCubit>().getAddress,
                      leadingIcon: Icons.location_on,
                      title: shop.address,
                    ),
                    const SizedBox(height: 8),
                    ShopDistenceInfo(
                      distance: widget.distance,
                      duration: widget.duration,
                      fixedCount: shop.ratingStars.toDouble(),
                    ),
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
                      textColor: Colors.white,
                      borderColor: Colors.white,
                      leadingicon: Icons.chat_bubble_outline,
                      leadingiconColor: Theme.of(context).colorScheme.primary,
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
                      leadingicon: Icons.phone,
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
                          (index) => CustomExpendedTail(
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
