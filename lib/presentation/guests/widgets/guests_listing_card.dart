import 'package:flutter/material.dart';

import '/components/cache_image.dart';
import '/data/models/guests_model.dart';
import '/utils/constants/k_colors.dart';

class GuestsListingCard extends StatelessWidget {
  final void Function() onPressed;
  final GuestsModel guest;
  const GuestsListingCard({
    required this.onPressed,
    required this.guest,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onPressed(),
      splashColor: KColors.transparentColor,
      highlightColor: KColors.transparentColor,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            CircleAvatar(
              radius: 22,
              backgroundColor: Colors.grey.shade300,
              child: CacheImage(
                image: guest.avatarUrl ?? '',
                initialsProfile: guest.initials ?? '',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    guest.name ?? "N/A",
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium
                        ?.copyWith(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    guest.email ?? 'N/A',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    guest.phone ?? 'N/A',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
