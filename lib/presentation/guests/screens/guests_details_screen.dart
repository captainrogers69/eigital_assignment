import 'package:eigitalassignment/presentation/guests/widgets/guests_alergies_section.dart';
import 'package:eigitalassignment/presentation/guests/widgets/guests_info_card.dart';
import 'package:eigitalassignment/presentation/guests/widgets/notes_section.dart';
import 'package:eigitalassignment/presentation/guests/widgets/profile_meta_card.dart';
import 'package:eigitalassignment/presentation/guests/widgets/recent_order_section.dart';
import 'package:eigitalassignment/presentation/guests/widgets/review_section.dart';
import 'package:eigitalassignment/utils/responsive/responsive.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '/components/appbars/wit_appbar.dart';
import '/components/k_tabbar.dart';
import '/data/models/guests_model.dart';
import '/presentation/guests/widgets/guests_book_header.dart';
import '/utils/constants/k_colors.dart';
import '/utils/constants/k_routes.dart';
import '/utils/responsive/responsive_wrapper.dart';

class GuestsDetailsScreen extends HookConsumerWidget {
  static const String id = KRoutes.guestDetailsScreen;
  final GuestsModel? previousguest;
  const GuestsDetailsScreen({required this.previousguest, super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // TextEditingController search = useTextEditingController();
    ScrollController scroll = useScrollController();
    TabController tabController = useTabController(initialLength: 5);
    // final listedGuests =
    //     ref.watch(guestsListingNotifierProvider).fetchedGuestsListing;
    return Scaffold(
      backgroundColor: KColors.scaffoldColor,
      appBar: Responsive.isMobile(context)
          ? WitAppBar(
              shouldBack: true,
              title: "",
            )
          : null,
      body: RefreshIndicator(
        color: KColors.primaryColor,
        onRefresh: () async {
          // await ref.read(guestsListingNotifierProvider).fetchGuestsListing();
        },
        child: RawScrollbar(
          thumbColor: KColors.grey600,
          controller: scroll,
          child: ResponsiveWrapper(
            child: CustomScrollView(
              controller: scroll,
              slivers: <Widget>[
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  sliver: SliverList(
                    delegate: SliverChildListDelegate(
                      [
                        SizedBox(height: 12),
                        GuestBookHeader(),
                        SizedBox(height: 12),
                        KTabbar(
                          controller: tabController,
                          tabs: [
                            "Profile",
                            "Reservation",
                            "Payment",
                            "Feedback",
                            "Order History"
                          ],
                        ),
                        SizedBox(height: 12),
                        GuestInfoCard(
                          extendedCards: [
                            SizedBox(),
                            // StatsRow(),
                            ProfileMetaCard(),
                            // LoyaltyStatsCard(),
                            // VisitStatsCard(),
                            // EmptyStateRow(),
                          ],
                        ),
                        SizedBox(height: 12),
                        AllergiesSection(),
                        SizedBox(height: 12),
                        UpcomingVisitsSection(),
                        SizedBox(height: 12),
                        NotesSection(),
                        SizedBox(height: 12),
                        RecentOrdersSection(),
                        SizedBox(height: 12),
                        OnlineReviewsSection(),
                        SizedBox(height: 150)
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
