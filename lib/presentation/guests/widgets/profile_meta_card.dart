import 'package:eigitalassignment/utils/responsive/responsive.dart';
import 'package:flutter/material.dart';

import '/utils/constants/k_colors.dart';

class ProfileMetaCard extends StatelessWidget {
  const ProfileMetaCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: KColors.scaffoldColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          _ProfileMetaRow(
            label: 'Loyalty',
            value: 'RF',
            isBold: true,
          ),
          SizedBox(height: 12),
          _ProfileMetaRow(
            label: 'Since',
            value: 'Enter',
            isPlaceholder: true,
          ),
          SizedBox(height: 12),
          _ProfileMetaRow(
            label: 'Birthday',
            value: 'Enter',
            icon: Icons.cake_outlined,
            isPlaceholder: true,
          ),
          SizedBox(height: 12),
          _ProfileMetaRow(
            label: 'Anniversary',
            value: 'Enter',
            icon: Icons.favorite_border,
            isPlaceholder: true,
            showDivider: false,
          ),
        ],
      ),
    );
  }
}

class _ProfileMetaRow extends StatelessWidget {
  final String label;
  final String value;
  final IconData? icon;
  final bool isBold, showDivider;
  final bool isPlaceholder;

  const _ProfileMetaRow({
    required this.label,
    required this.value,
    this.icon,
    this.isBold = false,
    this.showDivider = true,
    this.isPlaceholder = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            if (Responsive.isMobile(context))
              Expanded(
                child: Row(
                  children: [
                    Text(
                      label,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    if (icon != null) ...[
                      const SizedBox(width: 4),
                      Icon(icon, size: 16, color: KColors.grey600),
                      const SizedBox(width: 4),
                    ],
                  ],
                ),
              )
            else
              Row(
                children: [
                  Text(
                    label,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  if (icon != null) ...[
                    const SizedBox(width: 4),
                    Icon(icon, size: 16, color: KColors.grey600),
                    const SizedBox(width: 4),
                  ],
                ],
              ),
            Text(
              value,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: isBold ? FontWeight.w900 : FontWeight.w400,
                    color: isPlaceholder ? KColors.grey400 : KColors.grey700,
                  ),
            ),
          ],
        ),
        if (showDivider) const SizedBox(height: 8),
        if (showDivider) const Divider(height: 1),
      ],
    );
  }
}
