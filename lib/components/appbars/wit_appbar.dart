import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sizer/sizer.dart';

import '/components/sizing_box.dart';
import '/services/routing_service.dart';
import '/utils/constants/k_colors.dart';
import '/utils/constants/k_styles.dart';
import '/utils/responsive/responsive.dart';

class WitAppBar extends ConsumerWidget implements PreferredSizeWidget {
  final GlobalKey<ScaffoldState>? drawerKey;
  final Widget? titleWidget, subtitleWidget;
  final List<Widget>? actions;
  final bool shouldBack;
  final bool? noActions;
  final String title;
  final Widget? leading;
  final double fontSize;
  // final Widget? bottom;
  const WitAppBar({
    this.drawerKey,
    this.subtitleWidget,
    this.shouldBack = true,
    this.noActions = false,
    required this.title,
    this.fontSize = 16,
    this.titleWidget,
    this.leading,
    this.actions,
    // this.bottom,
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Responsive.isTablet(context) || Responsive.isDesktop(context)
        ? PreferredSize(
            preferredSize: const Size.fromHeight(120.0),
            child: AppBar(
              toolbarHeight: 120.0,
              scrolledUnderElevation: 0,
              automaticallyImplyLeading: drawerKey != null
                  ? true
                  : shouldBack
                      ? false
                      : true,
              flexibleSpace: Container(),
              centerTitle: true,
              backgroundColor: Colors.transparent,
              elevation: 0,
              leadingWidth: 100,
              actions: noActions! ? [] : actions ?? [],
              leading: drawerKey != null
                  ? IconButton(
                      onPressed: () {
                        drawerKey?.currentState?.openDrawer();
                      },
                      icon: const Icon(
                        Icons.menu,
                        color: KColors.primaryColor,
                        size: 40,
                      ),
                    )
                  : leading ??
                      IconButton(
                        onPressed: () {
                          ref.read(routingService).pop();
                        },
                        icon: Icon(
                          Platform.isAndroid
                              ? Icons.arrow_back
                              : Icons.arrow_back_ios,
                          color: KColors.primaryColor,
                          size: 40,
                        ),
                      ),
              title: titleWidget ??
                  Text(
                    title,
                    style: Kstyles.kAppBarTextStyle.copyWith(
                      fontSize: shouldBack ? 15.5.sp : 15.sp,
                      color: KColors.primaryColor,
                    ),
                  ),
              shape: const Border(
                bottom: BorderSide(width: 1, color: Colors.black12),
              ),
            ),
          )
        : shouldBack
            ? AppBar(
                backgroundColor: KColors.whiteColor,
                // leadingWidth: Responsive.isMobile(context) ? 56 : 112,
                leading:
                    leading ?? const BackButton(color: KColors.primaryColor),
                automaticallyImplyLeading: shouldBack ? false : true,
                actions: noActions! ? [] : actions ?? [],
                centerTitle: false,
                scrolledUnderElevation: 0,
                elevation: 0,
                title: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      'assets/splash_logo.png',
                      height: 40,
                      width: 40,
                    ),
                    const Sbw(w: 12),
                    titleWidget ??
                        Text(
                          title,
                          style: Kstyles.kAppBarTextStyle.copyWith(
                            fontSize: shouldBack ? 15.5.sp : 15.sp,
                            color: KColors.primaryColor,
                          ),
                        ),
                  ],
                ),
                /* bottom: PreferredSize(
              preferredSize: preferredSize,
              child: bottom ?? const SizedBox(),
            ), */
              )
            : AppBar(
                backgroundColor: KColors.whiteColor,
                automaticallyImplyLeading: drawerKey != null
                    ? true
                    : shouldBack
                        ? false
                        : true,
                actions: noActions! ? [] : actions ?? [],
                centerTitle: false,
                scrolledUnderElevation: 0,
                elevation: 0,
                leading: drawerKey == null
                    ? const SizedBox.shrink()
                    : IconButton(
                        onPressed: () {
                          drawerKey?.currentState?.openDrawer();
                          log("pressed");
                        },
                        icon: const Icon(
                          Icons.menu,
                          color: KColors.primaryColor,
                        ),
                      ),
                // leadingWidth: 90,
                title: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    titleWidget ??
                        Text(
                          title,
                          style: Kstyles.kAppBarTextStyle.copyWith(
                            color: KColors.primaryColor,
                            fontSize: fontSize,
                          ),
                        ),
                    subtitleWidget ?? const SizedBox()
                  ],
                ),
                /* bottom: PreferredSize(
              preferredSize: preferredSize,
              child: bottom ?? const SizedBox(),
            ), */
              );
  }

  @override
  Size get preferredSize => Size.fromHeight(
      /*  bottom != null
      ? 1.5 * AppBar().preferredSize.height: */
      AppBar().preferredSize.height);
}
