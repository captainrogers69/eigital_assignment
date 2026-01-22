import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '/components/buttons/k_button.dart';
import '/components/cache_image.dart';
import '/components/k_divider.dart';
import '/data/models/guests_model.dart';
import '/presentation/guests/widgets/guests_empty_state.dart';
import '/presentation/guests/widgets/guests_stats_row.dart';
import '/presentation/guests/widgets/loyalty_stats_card.dart';
import '/presentation/guests/widgets/profile_meta_card.dart';
import '/utils/constants/k_colors.dart';
import '/utils/responsive/responsive.dart';

class GuestInfoCard extends StatelessWidget {
  final GuestsModel? guest;
  const GuestInfoCard({
    required this.guest,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final extendedCards = [
      StatsRow(),
      ProfileMetaCard(),
      LoyaltyStatsCard(),
      VisitStatsCard(),
      EmptyStateRow(),
    ];
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: KColors.whiteColor,
      ),
      child: Column(
        children: [
          _LocalGuestCard(guest: guest),
          RegularDivider(
            color: KColors.grey300,
            vertical: 10,
            thick: 2,
          ),
          if (Responsive.isMobile(context))
            Column(
              children: List.generate(
                extendedCards.length,
                (index) {
                  return Column(
                    children: [
                      extendedCards[index],
                      SizedBox(height: 12),
                    ],
                  );
                },
              ),
            )
          else ...[
            StatsRow(),
            SizedBox(height: 12),
            ProfileMetaCard(),
            SizedBox(height: 12),
            Row(
              children: [
                Expanded(child: LoyaltyStatsCard()),
                SizedBox(width: 12),
                Expanded(child: VisitStatsCard()),
              ],
            ),
            SizedBox(height: 12),
            EmptyStateRow(),
            SizedBox(height: 12),
          ],
        ],
      ),
    );
  }
}

class _LocalGuestCard extends StatelessWidget {
  final GuestsModel? guest;
  const _LocalGuestCard({required this.guest});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          CircleAvatar(
            radius: 38,
            child: CacheImage(
              image: guest?.avatarUrl ?? guest?.initials ?? 'U',
              height: double.infinity,
              width: double.infinity,
            ),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                guest?.name ?? 'Lia Thomas',
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 4),
              Text(guest?.email ?? 'lia.thomas516@reddit.com'),
              Text(guest?.phone ?? '+1 212-450-7890'),
              const SizedBox(height: 8),
              KButton(
                onTap: () {},
                label: 'Add Tags',
                roundCorner: 21,
                width: Responsive.isMobile(context) ? null : 15.w,
                labelSize: Responsive.isMobile(context) ? 13.5.sp : 12.sp,
              ),
            ],
          )
        ],
      ),
    );
  }
}
