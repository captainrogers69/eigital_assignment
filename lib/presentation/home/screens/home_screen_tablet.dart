// ignore_for_file: deprecated_member_use

import 'dart:developer';

import 'package:eigitalassignment/data/models/guests_model.dart';
import 'package:eigitalassignment/presentation/guests/screens/guests_details_screen.dart';
import 'package:eigitalassignment/presentation/guests/screens/guests_listing_screen.dart';
import 'package:eigitalassignment/utils/constants/k_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '/components/app_drawer.dart';
import '/components/appbars/wit_appbar.dart';
import '/presentation/guests/notifier/book_listing_notifier.dart';

class HomeScreenTablet extends HookConsumerWidget {
  const HomeScreenTablet({super.key});

  static const double guestDrawerWidth = 300;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ValueNotifier<bool> isGuestDrawerOpen = useState(true);
    ValueNotifier<GuestsModel?> selectedGuest = useState(
        (ref.read(guestsListingNotifierProvider).fetchedGuestsListing.data ??
                [])
            .firstOrNull);
    return Scaffold(
      appBar: WitAppBar(
        title: "",
        shouldBack: false,
        leading: IconButton(
          onPressed: () {
            try {
              isGuestDrawerOpen.value = true;
            } catch (e) {
              log("pressed $e");
            }
            log("pressed");
          },
          icon: const Icon(
            Icons.menu,
            color: KColors.whiteColor,
          ),
        ),
        actions: [],
      ),
      body: Row(
        children: [
          AppDrawer(isTablet: true),
          Expanded(
            child: Stack(
              children: [
                GuestsDetailsScreen(
                  previousguest: selectedGuest.value,
                ),
                if (isGuestDrawerOpen.value)
                  Positioned.fill(
                    child: GestureDetector(
                      onTap: () {
                        isGuestDrawerOpen.value = false;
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
                  left: isGuestDrawerOpen.value ? 0 : -guestDrawerWidth,
                  child: SizedBox(
                    width: guestDrawerWidth,
                    child: GuestsListingScreen(
                      onPressed: (p0) {
                        selectedGuest.value = p0;
                        isGuestDrawerOpen.value = false;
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