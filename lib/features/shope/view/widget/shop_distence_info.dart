import 'package:flutter/material.dart';

class ShopDistenceInfo extends StatelessWidget {
  final double distance;
  final double duration;
  final double fixedCount;

  const ShopDistenceInfo({
    super.key,
    required this.distance,
    required this.duration,
    required this.fixedCount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF101816),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Expanded(
            child: _StatItem(
              icon: Icons.near_me_outlined,
              title: distance.toStringAsFixed(2),
              subtitle: 'Nearby',
              
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            decoration: BoxDecoration(
              color: const Color(0xFF1A2320),
              borderRadius: BorderRadius.circular(16),
            ),
            child: _StatItem(
              icon: Icons.bolt,
              title: duration.toStringAsFixed(2),
              subtitle: 'duration',
            ),
          ),
          Expanded(
            child: _StatItem(
              icon: Icons.handyman_outlined,
              title: fixedCount.toString(),
              subtitle: 'Fixed',
            ),
          ),
        ],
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
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        Text(subtitle),
      ],
    );
  }
}
