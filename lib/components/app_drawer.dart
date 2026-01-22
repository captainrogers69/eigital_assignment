import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sizer/sizer.dart';

import '/utils/constants/k_assets.dart';
import '/utils/constants/k_colors.dart';

class AppDrawer extends StatelessWidget {
  final GlobalKey<ScaffoldState>? drawerkey;
  final bool isTablet;
  const AppDrawer({
    required this.isTablet,
    this.drawerkey,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 70,
      child: Drawer(
        backgroundColor: KColors.primaryColor,
        shape: Border(),
        child: SafeArea(
          child: Column(
            // spacing: 30.sp,
            children: [
              SizedBox(height: 24),
              if (!isTablet)
                PrimeDrawerItem(
                  onPressed: () {},
                  icon: KAssets.drawer1,
                  widget: Icon(
                    Icons.menu,
                    color: KColors.whiteColor,
                  ),
                ),
              PrimeDrawerItem(
                onPressed: () {},
                icon: KAssets.drawer5,
              ),
              PrimeDrawerItem(
                onPressed: () {},
                icon: KAssets.drawer4,
              ),
              PrimeDrawerItem(
                onPressed: () {},
                icon: KAssets.drawer3,
              ),
              PrimeDrawerItem(
                onPressed: () {},
                icon: KAssets.drawer2,
              ),
              PrimeDrawerItem(
                onPressed: () {},
                icon: KAssets.drawer1,
              ),
              PrimeDrawerItem(
                onPressed: () {},
                icon: KAssets.splashIcon,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PrimeDrawerItem extends StatelessWidget {
  final void Function() onPressed;
  final Widget? widget;
  final String icon;
  const PrimeDrawerItem({
    required this.onPressed,
    required this.icon,
    this.widget,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onPressed(),
      child: Padding(
        padding: EdgeInsets.only(bottom: 30.sp),
        child: widget ??
            SvgPicture.asset(
              icon,
            ),
      ),
    );
  }
}
