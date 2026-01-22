import 'package:eigitalassignment/presentation/home/screens/home_screen_tablet.dart';
import 'package:eigitalassignment/utils/responsive/responsive.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '/components/bottom_sheet_wrap.dart';
import '/components/k_divider.dart';
import '/components/screen_wrapper.dart';
import '/components/textfields/search_textfield.dart';
import '/data/api/api_status.dart';
import '/data/models/guests_model.dart';
import '/presentation/guests/notifier/book_listing_notifier.dart';
import '/presentation/guests/widgets/guests_listing_card.dart';
import '/services/routing_service.dart';
import '/utils/constants/k_colors.dart';
import '/utils/constants/k_routes.dart';
import '/utils/responsive/responsive_wrapper.dart';

class GuestsListingScreen extends HookConsumerWidget {
  static const String id = KRoutes.guestListingScreen;
  final void Function(GuestsModel)? onPressed;
  const GuestsListingScreen({this.onPressed, super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    TextEditingController search = useTextEditingController();
    ScrollController scroll = useScrollController();
    final listedGuests =
        ref.watch(guestsListingNotifierProvider).fetchedGuestsListing;
    return Scaffold(
      body: RefreshIndicator(
        color: KColors.primaryColor,
        onRefresh: () async {
          await ref.read(guestsListingNotifierProvider).fetchGuestsListing();
        },
        child: RawScrollbar(
          thumbColor: KColors.grey600,
          controller: scroll,
          child: ResponsiveWrapper(
            child: CustomScrollView(
              controller: scroll,
              slivers: <Widget>[
                if (!Responsive.isMobile(context))
                  SliverToBoxAdapter(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        TextButton(
                          onPressed: () {
                            ref.read(guesDrawerOpenProvider.notifier).state =
                                false;
                          },
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.arrow_back_ios,
                              ),
                              Text("Settings"),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                if ((listedGuests.data ?? []).isNotEmpty)
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12)
                          .copyWith(top: 12),
                      child: SearchTextfield(
                        hintText: "Search by Guest name",
                        search: search,
                        onFilterPressed: () {
                          //TODO: handle search and filters here
                          /* ref.read(dialogProvider).openSheet(
                                dialog: BooksListingFilterSheet(),
                              ); */
                        },
                      ),
                    ),
                  ),
                SliverToBoxAdapter(
                  child: AnimatedFooter(
                    visible: true,
                    child: ScreenWrapper(
                      emptyMessage: (listedGuests.error ?? '').isNotEmpty
                          ? "Something went wrong"
                          : "There are no active Guests found.",
                      isFetching: listedGuests is Loading,
                      isEmpty: (listedGuests.data ?? []).isEmpty,
                      child: SizedBox(height: 12),
                    ),
                  ),
                ),
                SliverList.separated(
                  itemCount: (listedGuests.data ?? []).length,
                  separatorBuilder: (context, index) {
                    return KDivider();
                  },
                  itemBuilder: (context, index) {
                    final guest = (listedGuests.data ?? [])[index];
                    return GuestsListingCard(
                      onPressed: () {
                        if (onPressed != null) {
                          onPressed!(guest);
                          return;
                        }
                        ref
                            .read(routingService)
                            .push(KRoutes.guestDetailsScreen, extra: guest);
                      },
                      guest: guest,
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
