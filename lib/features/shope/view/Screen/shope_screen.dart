import 'package:fixnear/core/widget/custom_edite_text.dart';
import 'package:fixnear/core/widget/primary_button.dart';
import 'package:fixnear/core/widget/secondary_button.dart';
import 'package:fixnear/features/profile/view/widget/custom_listtail_card.dart';
import 'package:fixnear/features/profile/view/widget/section_title_widget.dart';
import 'package:fixnear/features/shope/controler/cubit/service_menu_cubit.dart';
import 'package:fixnear/features/shope/model/service_menu_model.dart';
import 'package:fixnear/features/shope/view/widget/shope_card_info.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ShopeScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<ShopeScreen> createState() => _ShopeScreenState();
}

class _ShopeScreenState extends State<ShopeScreen> {
  final TextEditingController modelNameController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  ServiceMenuCategory? selectedCategory;

  String? modelNAmeValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Model Name is required';
    }

    return null;
  }

  String? priceValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Price is required';
    }

    return null;
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      if (selectedCategory == null) return;
      context.read<ServiceMenuCubit>().addItemToMenu(
        ServiceMenuModel(
          category: selectedCategory!,
          modelName: modelNameController.text,
          price: double.parse(priceController.text),
        ),
      );
      modelNameController.clear();
      priceController.clear();
      Navigator.of(context).pop();
    }
  }

  Future<void> showAddItemDialog(BuildContext context) async {
    await showModalBottomSheet(
      context: context,
      backgroundColor: Theme.of(context).colorScheme.surfaceContainer,
      builder: (context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Text(
                "Add Item To Menu",
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 12),

              CustomEditeText(
                conteoller: modelNameController,
                text: "Model Name",
                icon: Icons.phone_android,
                validator: (value) => modelNAmeValidator(value),
              ),
              const SizedBox(height: 8),
              CustomEditeText(
                conteoller: priceController,
                text: "Price",
                icon: Icons.attach_money_outlined,
                validator: (value) => priceValidator(value),
                textInputType: .number,
              ),
              const SizedBox(height: 8),

              DropdownButtonFormField<ServiceMenuCategory>(
                initialValue: selectedCategory,
                decoration: const InputDecoration(labelText: 'Category'),
                items: ServiceMenuCategory.values.map((category) {
                  return DropdownMenuItem(
                    value: category,
                    child: Text(category.label),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedCategory = value;
                  });
                },
                validator: (value) =>
                    value == null ? "Please select a category" : null,
              ),
              const SizedBox(height: 12),
              PrimaryButton(
                onPressed: _submit,
                text: "Add Item",
                tailingicon: Icons.add,
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ListView(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.all(Radius.circular(12)),
              color: Theme.of(context).colorScheme.surfaceContainer,
            ),
            child: const Column(
              children: [
                ShopeCardInfo(
                  name: "Omar Khodja",
                  subtitle: "Shope",
                  profileImage: null,
                ),
                SizedBox(height: 8),
                CustomListtailCard(
                  leadingIcon: Icons.location_on,
                  title: "Msilla ",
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
                  text: "Send Message",
                  textColor: Colors.white,
                  borderColor: Colors.white,
                  leadingicon: Icons.chat_bubble_outline,
                  leadingiconColor: Theme.of(context).colorScheme.primary,
                ),
              ),
              const SizedBox(width: 5),
              Expanded(
                child: PrimaryButton(
                  onPressed: () {},
                  text: "Call Provider",
                  leadingicon: Icons.phone,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Row(
            children: [
              Expanded(child: Divider(thickness: 0.5)),
              SectionTitleWidget(title: "Service Menu "),
              Expanded(child: Divider(thickness: 0.5)),
            ],
          ),
          const SizedBox(height: 8),
          BlocConsumer<ServiceMenuCubit, ServiceMenuState>(
            builder: (context, state) {
              return SizedBox();
            },
            listener: (context, state) {
              if (state is ServiceMenuData) {
                debugPrint(state.menu.toString());
              }
              if (state is ServiceMenuError) {
                debugPrint(state.error);
              }
            },
          ),
          const SizedBox(height: 8),
          Center(
            child: IconButton(
              onPressed: () {
                showAddItemDialog(context);
              },
              icon: const Icon(Icons.add, size: 40),
              constraints: const BoxConstraints(),
              style: IconButton.styleFrom(
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                padding: const EdgeInsets.all(12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
/*  CustomExpendedTail(
            subTitle: "4000 - 10000 DZ",
            collapsedBackgroundColor: Theme.of(context)
                .colorScheme
                .surfaceContainer,
            title: "Screen Replacment",
            leadingIcon: Icons.phone_android,
            children: const [
              CustomListtailCard(title: "Iphone 13", subtitle: "4000 DZ"),
              CustomListtailCard(title: "Samsung S24", subtitle: "5000 DZ"),
            ],
          ),
          CustomExpendedTail(
            subTitle: "4000 - 10000 DZ",

            collapsedBackgroundColor: Theme.of(context)
                .colorScheme
                .surfaceContainer,
            title: "Battery Swap",
            leadingIcon: Icons.battery_full_rounded,
            children: const [
              CustomListtailCard(title: "Iphone 13", subtitle: "4000 DZ"),
              CustomListtailCard(title: "Samsung S24", subtitle: "5000 DZ"),
            ],
          ),
          CustomExpendedTail(
            subTitle: "4000 - 10000 DZ",

            collapsedBackgroundColor: Theme.of(context)
                .colorScheme
                .surfaceContainer,
            title: "Charging Port",
            leadingIcon: Icons.electric_bolt,
            children: const [
              CustomListtailCard(title: "Iphone 13", subtitle: "4000 DZ"),
              CustomListtailCard(title: "Samsung S24", subtitle: "5000 DZ"),
            ],
          ), */
