import 'package:flutter/material.dart';

class CustomExpendedTail extends StatelessWidget {
  const CustomExpendedTail({
    super.key,
    required this.title,
    required this.children,
    required this.leadingIcon,
  });
  final String title;
  final List<Widget> children;
  final IconData? leadingIcon;

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
      child: Card(
        child: ExpansionTile(
          maintainState: true,
          backgroundColor: Theme.of(context).colorScheme.surfaceContainer,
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
