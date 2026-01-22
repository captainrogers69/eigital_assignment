import 'package:eigitalassignment/components/k_divider.dart';
import 'package:eigitalassignment/utils/constants/k_colors.dart';
import 'package:eigitalassignment/utils/responsive/responsive.dart';
import 'package:flutter/material.dart';

class StatsRow extends StatelessWidget {
  const StatsRow({super.key});

  @override
  Widget build(BuildContext context) {
    bool isMobile = Responsive.isMobile(context);
    List<_StatTile> local = [
      _StatTile('Last Visit', '-- --'),
      _StatTile('Average Spend', '\$0.00'),
      _StatTile('Lifetime Spend', '\$0.00'),
      _StatTile('Total Orders', '0'),
      _StatTile('Average Tip', '\$0.00'),
    ];
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(11),
        color: KColors.scaffoldColor,
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            // crossAxisAlignment: CrossAxisAlignment.start,
            children: List.generate(
              isMobile ? local.take(3).length : local.length,
              (index) {
                final temp = isMobile ? local.take(3).toList() : local;
                return Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    temp[index],
                    if (index != (temp.length - 1))
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: VerticallyDivider(height: 40),
                      ),
                  ],
                );
              },
            ),
          ),
          if (isMobile)
            Padding(
              padding: const EdgeInsets.only(top: 15),
              child: Row(
                // mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: List.generate(
                  local.skip(3).length,
                  (index) {
                    final temp = local.skip(3).toList();
                    return Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        temp[index],
                        if (index != (temp.length - 1))
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            child: VerticallyDivider(height: 40),
                          ),
                      ],
                    );
                  },
                ),
              ),
            )
        ],
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  final String label;
  final String value;

  const _StatTile(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: Theme.of(context)
              .textTheme
              .titleMedium
              ?.copyWith(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 4),
        Text(label),
      ],
    );
  }
}
