import 'package:eigitalassignment/presentation/guests/widgets/review_section.dart';
import 'package:eigitalassignment/utils/constants/k_assets.dart';
import 'package:eigitalassignment/utils/constants/k_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class NotesSection extends StatelessWidget {
  const NotesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionContainer(
      title: 'NOTES',
      child: Column(
        children: const [
          NotesRow(
            icon: KAssets.generalnotes,
            title: 'General',
          ),
          NotesRow(
            icon: KAssets.relationnotes,
            title: 'Special Relation',
          ),
          NotesRow(
            icon: KAssets.seatingnotes,
            title: 'Seating Preferences',
          ),
          NotesRow(
            icon: KAssets.notenotes,
            title: 'Special Note*',
          ),
          NotesRow(
            icon: KAssets.alergiesnotes,
            title: 'Allergies',
            showDivider: false,
          ),
        ],
      ),
    );
  }
}

class NotesRow extends StatelessWidget {
  final String icon;
  final String title;
  final bool showDivider;

  const NotesRow({
    super.key,
    required this.icon,
    required this.title,
    this.showDivider = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Icon(icon, size: 20),
              SvgPicture.asset(icon, height: 22),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context)
                          .textTheme
                          .bodyLarge
                          ?.copyWith(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Add notes',
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(color: KColors.grey400),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (showDivider) const Divider(height: 1),
      ],
    );
  }
}
