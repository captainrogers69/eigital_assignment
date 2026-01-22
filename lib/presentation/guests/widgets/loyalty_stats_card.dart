import 'package:eigitalassignment/components/k_divider.dart';
import 'package:eigitalassignment/utils/constants/k_colors.dart';
import 'package:flutter/material.dart';

class LoyaltyStatsCard extends StatelessWidget {
  const LoyaltyStatsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return _BaseStatCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _CardTitle('LOYALTY'),
          const SizedBox(height: 12),
          _StatGrid(
            items: const [
              _MiniStat('0', 'Earned'),
              _MiniStat('0', 'Redeemed'),
              _MiniStat('0', 'Available'),
              _MiniStat('\$ 00.00', 'Amount'),
            ],
          ),
        ],
      ),
    );
  }
}

class VisitStatsCard extends StatelessWidget {
  const VisitStatsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return _BaseStatCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _CardTitle('VISITS'),
          const SizedBox(height: 12),
          _StatGrid(
            items: const [
              _MiniStat('0', 'Total Visits'),
              _MiniStat('0', 'Upcoming'),
              _MiniStat('0', 'Canceled'),
              _MiniStat('0', 'No Shows'),
            ],
          ),
        ],
      ),
    );
  }
}

class _CardTitle extends StatelessWidget {
  final String text;

  const _CardTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: Theme.of(context)
          .textTheme
          .labelLarge
          ?.copyWith(color: KColors.grey600),
    );
  }
}

class _BaseStatCard extends StatelessWidget {
  final Widget child;

  const _BaseStatCard({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: KColors.scaffoldColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: child,
    );
  }
}

class _StatGrid extends StatelessWidget {
  final List<_MiniStat> items;

  const _StatGrid({required this.items});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: items[0]),
            const VerticallyDivider(
              width: 1.8,
              height: 35,
            ),
            SizedBox(width: 15),
            Expanded(child: items[1]),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(child: items[2]),
            const VerticallyDivider(
              width: 1.8,
              height: 35,
            ),
            SizedBox(width: 15),
            Expanded(child: items[3]),
          ],
        ),
      ],
    );
  }
}

class _MiniStat extends StatelessWidget {
  final String value;
  final String label;

  const _MiniStat(this.value, this.label);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: Theme.of(context)
              .textTheme
              .titleMedium
              ?.copyWith(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}
