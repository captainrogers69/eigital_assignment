import 'package:eigitalassignment/components/k_divider.dart';
import 'package:eigitalassignment/presentation/guests/widgets/review_section.dart';
import 'package:eigitalassignment/utils/constants/k_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class RecentOrdersSection extends StatelessWidget {
  const RecentOrdersSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionContainer(
      title: 'RECENT ORDERS',
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 24),
        child: Row(
          children: [
            SvgPicture.asset(KAssets.recentOrder, height: 30),
            const SizedBox(width: 12),
            VerticallyDivider(height: 30),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'No Recent Orders to Show',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
