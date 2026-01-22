import 'package:eigitalassignment/utils/constants/k_assets.dart';
import 'package:eigitalassignment/utils/constants/k_colors.dart';
import 'package:eigitalassignment/utils/responsive/responsive.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class EmptyStateRow extends StatelessWidget {
  const EmptyStateRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Responsive.isMobile(context)
        ? Column(
            children: const [
              _EmptyCard(KAssets.items, 'No Ordered Items'),
              SizedBox(height: 12),
              _EmptyCard(KAssets.recentVehicle, 'No Recent Vehicle'),
              SizedBox(height: 12),
            ],
          )
        : Row(
            children: const [
              Expanded(child: _EmptyCard(KAssets.items, 'No Ordered Items')),
              SizedBox(width: 16),
              Expanded(
                  child:
                      _EmptyCard(KAssets.recentVehicle, 'No Recent Vehicle')),
            ],
          );
  }
}

class _EmptyCard extends StatelessWidget {
  final String icon;
  final String text;

  const _EmptyCard(this.icon, this.text);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(11),
        color: KColors.scaffoldColor,
      ),
      child: Row(
        children: [
          SvgPicture.asset(icon, height: 22),
          const SizedBox(width: 12),
          Text(text),
        ],
      ),
    );
  }
}
