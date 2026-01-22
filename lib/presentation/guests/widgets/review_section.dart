import 'dart:developer';

import 'package:eigitalassignment/utils/constants/k_assets.dart';
import 'package:eigitalassignment/utils/constants/k_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class OnlineReviewsSection extends StatelessWidget {
  const OnlineReviewsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionContainer(
      title: 'ONLINE REVIEWS',
      child: SizedBox(
        height: 180,
        child: ListView(
          scrollDirection: Axis.horizontal,
          children: const [
            ReviewCard(
              platformIcon: KAssets.google,
              rating: 4,
              review:
                  'The food was absolutely delicious and served with great presentation.',
            ),
            ReviewCard(
              platformIcon: KAssets.google,
              rating: 3,
              review:
                  'The service was prompt and attentive, making our evening enjoyable.',
            ),
            ReviewCard(
              platformIcon: KAssets.google,
              rating: 2,
              review:
                  'I highly recommend trying their Japan Chicken. It was bursting with flavor.',
            ),
          ],
        ),
      ),
    );
  }
}

class ReviewCard extends StatelessWidget {
  final String platformIcon;
  final int rating;
  final String review;

  const ReviewCard({
    super.key,
    required this.platformIcon,
    required this.rating,
    required this.review,
  });

  @override
  Widget build(BuildContext context) {
    log("here $platformIcon");
    return Container(
      width: 260,
      margin: const EdgeInsets.only(right: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: KColors.whiteColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: KColors.grey200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon(platformIcon, size: 28),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                platformIcon,
                height: 25,
              ),
            ],
          ),
          const SizedBox(height: 12),
          _RatingStars(rating),
          const SizedBox(height: 12),
          Text(
            review,
            maxLines: 4,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}

class _RatingStars extends StatelessWidget {
  final int rating;
  const _RatingStars(this.rating);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(
        5,
        (index) => SvgPicture.asset(
          KAssets.starfill,
          height: 20,
          colorFilter: ColorFilter.mode(
            index < rating ? Colors.orange : KColors.grey300,
            BlendMode.srcIn,
          ),
        ),
      ),
    );
  }
}

class SectionContainer extends StatelessWidget {
  final String title;
  final Widget child;

  const SectionContainer({
    required this.title,
    required this.child,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context)
              .textTheme
              .labelLarge
              ?.copyWith(color: KColors.grey500),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: KColors.whiteColor,
            borderRadius: BorderRadius.circular(14),
          ),
          child: child,
        ),
        const SizedBox(height: 24),
      ],
    );
  }
}
