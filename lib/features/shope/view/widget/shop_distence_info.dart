import 'package:fixnear/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class ShopDistenceInfo extends StatelessWidget {
  final String distance;
  final String duration;
  final double fixedCount;

  const ShopDistenceInfo({
    super.key,
    required this.distance,
    required this.duration,
    required this.fixedCount,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Expanded(
              child: _StatItem(
                icon: Icons.near_me_outlined,
                title: distance,
                subtitle: AppLocalizations.of(context)!.nearby,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainer,
                borderRadius: BorderRadius.circular(16),
              ),
              child: _StatItem(
                icon: Icons.local_taxi,
                title: duration,
                subtitle: AppLocalizations.of(context)!.toGetThere,
              ),
            ),
            Expanded(
              child: _StatItem(
                icon: Icons.star,
                color: Colors.amber,
                title: fixedCount.toStringAsFixed(1),
                subtitle: AppLocalizations.of(context)!.star,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color? color;

  const _StatItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          color: color ?? Theme.of(context).colorScheme.primary,
          size: 22,
        ),
        const SizedBox(height: 8),
        Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        Text(subtitle),
      ],
    );
  }
}
