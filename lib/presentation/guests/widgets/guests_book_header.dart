import 'package:eigitalassignment/utils/constants/k_assets.dart';
import 'package:eigitalassignment/utils/constants/k_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class GuestBookHeader extends StatelessWidget {
  const GuestBookHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: KColors.whiteColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // const Icon(Icons.bookmark_outline, size: 40),
            SvgPicture.asset(KAssets.bookmark),
            const SizedBox(height: 12),
            Text(
              'Guest Book',
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Text(
              'The guest book feature remembers your guests\' dietary needs, '
              'allergies, and favorite dishes. It organizes dining preferences '
              'for a customized and memorable experience.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}
