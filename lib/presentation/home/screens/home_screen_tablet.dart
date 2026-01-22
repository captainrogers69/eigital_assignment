// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

import '/components/app_drawer.dart';
import '/components/appbars/wit_appbar.dart';
import '/data/models/guests_model.dart';
import '/presentation/auth/notifier/auth_notifier.dart';
import '/presentation/guests/notifier/book_listing_notifier.dart';
import '/presentation/guests/screens/guests_details_screen.dart';
import '/presentation/guests/screens/guests_listing_screen.dart';
import '/utils/constants/k_assets.dart';
import '/utils/constants/k_colors.dart';
import '/utils/constants/k_styles.dart';

// ValueNotifier<bool> isGuestDrawerOpen = useState(true);

final guesDrawerOpenProvider = StateProvider<bool>((ref) {
  return true;
});

class HomeScreenTablet extends HookConsumerWidget {
  const HomeScreenTablet({super.key});

  static const double guestDrawerWidth = 300;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ValueNotifier<GuestsModel?> selectedGuest = useState(
        (ref.watch(guestsListingNotifierProvider).fetchedGuestsListing.data ??
                [])
            .firstOrNull);
    DateTime localTime = DateTime.now();
    return Scaffold(
      appBar: WitAppBar(
        title: "",
        shouldBack: false,
        actions: [
          Text(
            DateFormat('hh:mm a').format(localTime),
            style: Kstyles.kAppBarTextStyle.copyWith(
              color: KColors.whiteColor,
              fontSize: 12.sp,
            ),
          ),
          SizedBox(width: 10),
          SvgPicture.asset(
            KAssets.wifi,
          ),
          SizedBox(width: 10),
          SvgPicture.asset(
            KAssets.notification,
          ),
          SizedBox(width: 10),
        ],
        leading: IconButton(
          onPressed: () {
            ref.read(guesDrawerOpenProvider.notifier).state = true;
          },
          icon: const Icon(
            Icons.menu,
            color: KColors.whiteColor,
          ),
        ),
      ),
      body: Row(
        children: [
          AppDrawer(
            version: ref.watch(authNotifierProvider).packageInfo?.version ?? '',
            isTablet: true,
          ),
          Expanded(
            child: Stack(
              children: [
                GuestsDetailsScreen(
                  previousguest: selectedGuest.value,
                ),
                if (ref.watch(guesDrawerOpenProvider))
                  Positioned.fill(
                    child: GestureDetector(
                      onTap: () {
                        ref.read(guesDrawerOpenProvider.notifier).state = false;
                      },
                      child: Container(
                        color: Colors.black.withOpacity(0.3),
                      ),
                    ),
                  ),
                AnimatedPositioned(
                  duration: const Duration(milliseconds: 250),
                  curve: Curves.easeOut,
                  top: 0,
                  bottom: 0,
                  left:
                      ref.watch(guesDrawerOpenProvider) ? 0 : -guestDrawerWidth,
                  child: SizedBox(
                    width: guestDrawerWidth,
                    child: GuestsListingScreen(
                      onPressed: (p0) {
                        selectedGuest.value = p0;
                        ref.read(guesDrawerOpenProvider.notifier).state = false;
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}



/* IconButton(
      onPressed: () async {
        await ref.read(dialogServiceProvider).openDialog(
              dialog: KAlertDialog(
                title: "Log out",
                subtitle: "Are you sure you want to log out ?",
                onAction: () {
                  ref.read(routingService).pop();
                  ref.read(authNotifierProvider).logout();
                },
                onCancel: () {
                  ref.read(routingService).pop();
                },
              ),
            );
      },
      icon: Icon(
        Icons.logout_outlined,
      ),
    ), */