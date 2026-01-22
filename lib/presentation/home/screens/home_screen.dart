// ignore_for_file: deprecated_member_use

import 'package:eigitalassignment/presentation/guests/screens/guests_listing_screen.dart';
import 'package:eigitalassignment/presentation/home/screens/home_screen_tablet.dart';
import 'package:eigitalassignment/utils/responsive/responsive.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '/components/app_drawer.dart';
import '/components/appbars/wit_appbar.dart';
import '/presentation/guests/notifier/book_listing_notifier.dart';
import '/utils/constants/k_routes.dart';

class HomeScreen extends HookConsumerWidget {
  static const id = KRoutes.homeScreen;
  const HomeScreen({super.key});

  // static final GlobalKey<ScaffoldState> drawerkey =
  //     useMemoized(() => GlobalKey<ScaffoldState>());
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
      actions: [],
    );

    if (Responsive.isMobile(context)) {
      return Scaffold(
        key: drawerkey,
        drawer: AppDrawer(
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
