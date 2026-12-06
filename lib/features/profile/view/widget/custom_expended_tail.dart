import 'package:flutter/material.dart';

class CustomExpendedTail extends StatelessWidget {
  const CustomExpendedTail({
    super.key,
    required this.title,
    required this.children,
    required this.leadingIcon,
    this.subTitleColor,
    this.subTitle,
    this.backgroundColor,
    this.collapsedBackgroundColor,
  });
  final String title;
  final List<Widget> children;
  final IconData? leadingIcon;
  final String? subTitle;
  final Color? backgroundColor;
  final Color? collapsedBackgroundColor;
  final Color? subTitleColor;
  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
      child: Card(
        child: ExpansionTile(
          maintainState: true,
          subtitle: subTitle != null
              ? Text(
                  subTitle!,
                  style: Theme.of(context).textTheme.bodyMedium!
                      .copyWith(color: Colors.green.withValues(alpha: 0.8)),
                )
              : null,

          backgroundColor:
              backgroundColor ?? Theme.of(context).colorScheme.surfaceContainer,
          collapsedBackgroundColor:
              collapsedBackgroundColor ?? Theme.of(context).colorScheme.surface,
          collapsedShape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          childrenPadding: const EdgeInsets.only(left: 12),
          initiallyExpanded: false,
          title: Text(title),
          leading: Icon(
            leadingIcon,
            color: Theme.of(context).colorScheme.primary,
          ),
          children: [...children],
        ),
      ),
    );
  }
}
