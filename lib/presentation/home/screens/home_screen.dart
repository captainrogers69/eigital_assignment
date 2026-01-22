// ignore_for_file: deprecated_member_use

import 'package:eigitalassignment/presentation/auth/notifier/auth_notifier.dart';
import 'package:eigitalassignment/utils/constants/k_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '/components/app_drawer.dart';
import '/components/appbars/wit_appbar.dart';
import '/presentation/guests/notifier/book_listing_notifier.dart';
import '/presentation/guests/screens/guests_listing_screen.dart';
import '/presentation/home/screens/home_screen_tablet.dart';
import '/utils/constants/k_routes.dart';
import '/utils/responsive/responsive.dart';

class HomeScreen extends HookConsumerWidget {
  static const id = KRoutes.homeScreen;
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final GlobalKey<ScaffoldState> drawerkey =
        useMemoized(() => GlobalKey<ScaffoldState>());
    useEffect(() {
      ref.read(guestsListingNotifierProvider).fetchGuestsListing();
      return null;
    }, []);

    final appbar = WitAppBar(
      title: "",
      shouldBack: false,
      drawerKey: drawerkey,
      titleWidget: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(
            KAssets.drawerSwitch,
          )
        ],
      ),
      actions: [],
    );

    if (Responsive.isMobile(context)) {
      return Scaffold(
        key: drawerkey,
        drawer: AppDrawer(
          version: ref.watch(authNotifierProvider).packageInfo?.version ?? '',
          drawerkey: drawerkey,
          isTablet: false,
        ),
        appBar: appbar,
        body: GuestsListingScreen(),
      );
    } else {
      return HomeScreenTablet();
    }
  }
}
