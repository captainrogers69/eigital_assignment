import 'package:eigitalassignment/components/buttons/k_button.dart';
import 'package:eigitalassignment/utils/constants/k_assets.dart';
import 'package:eigitalassignment/utils/constants/k_colors.dart';
import 'package:eigitalassignment/utils/responsive/responsive.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sizer/sizer.dart';

class AllergiesSection extends StatelessWidget {
  const AllergiesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return _Section(
      title: 'ALLERGIES',
      action: 'Add',
      icon: KAssets.alergies,
      content: 'No Allergies',
    );
  }
}

class UpcomingVisitsSection extends StatelessWidget {
  const UpcomingVisitsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return _Section(
      title: 'UPCOMING VISITS',
      action: 'Book A Visit',
      icon: KAssets.visits,
      content: 'No Upcoming Visits',
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final String content;
  final String action;
  final String icon;

  const _Section({
    required this.title,
    required this.content,
    required this.action,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(11),
            color: KColors.whiteColor,
          ),
          child: Row(
            children: [
              SvgPicture.asset(icon, height: 22),
              const SizedBox(width: 12),
              Expanded(child: Text(content)),
              KButton(
                onTap: () {},
                label: action,
                roundCorner: 21,
                width: Responsive.isMobile(context) ? null : 15.w,
                labelSize: Responsive.isMobile(context) ? 13.5.sp : 12.sp,
              ),
              // ElevatedButton(onPressed: () {}, child: Text(action)),
            ],
          ),
        ),
      ],
    );
  }
}
