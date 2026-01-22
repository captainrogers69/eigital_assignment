import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '/components/buttons/k_button.dart';
import '/components/cache_image.dart';
import '/utils/constants/k_colors.dart';
import '/utils/responsive/responsive.dart';

class GuestInfoCard extends StatelessWidget {
  final List<Widget>? extendedCards;
  const GuestInfoCard({required this.extendedCards, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: KColors.whiteColor,
      ),
      child: /* Responsive.isMobile(context)
          ? Column(
              children: [
                _LocalGuestCard(),
                RegularDivider(
                  color: KColors.grey300,
                  vertical: 10,
                  thick: 2,
                ),
                // extendedCard ?? SizedBox(),
                Column(
                  children: List.generate(
                    extendedCards?.length ?? 0,
                    (index) {
                      return Column(
                        children: [
                          extendedCards?[index] ?? SizedBox.shrink(),
                          SizedBox(height: 12),
                        ],
                      );
                    },
                  ),
                )
              ],
            )
          : */
          Column(
        children: [
          _LocalGuestCard(),
          SizedBox(width: 10),
          Column(
            children: List.generate(
              extendedCards?.length ?? 0,
              (index) {
                return Row(
                  children: [
                    extendedCards?[index] ?? SizedBox.shrink(),
                    SizedBox(height: 10),
                  ],
                );
              },
            ),
          )
        ],
      ),
    );
  }
}

class _LocalGuestCard extends StatelessWidget {
  const _LocalGuestCard();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 38,
            child: CacheImage(
              image: 'https://i.pravatar.cc/150?img=1',
              height: double.infinity,
              width: double.infinity,
            ),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Lia Thomas',
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 4),
              const Text('lia.thomas516@reddit.com'),
              const Text('+1 212-450-7890'),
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
