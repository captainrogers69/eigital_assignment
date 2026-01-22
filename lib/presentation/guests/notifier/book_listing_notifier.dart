import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '/data/api/api_status.dart';
import '/data/models/guests_model.dart';
import '/data/repositories/guests_repository.dart';

final guestsListingNotifierProvider =
    ChangeNotifierProvider<GuestsListingNotifier>((ref) {
  return GuestsListingNotifier(ref);
});

abstract class BaseGuestsListingNotifier {
  Future<void> fetchGuestsListing({bool isRefreshing = false});
}

class GuestsListingNotifier extends ChangeNotifier
    implements BaseGuestsListingNotifier {
  final Ref _ref;
  GuestsListingNotifier(this._ref);

  /// ======================= [Guests_Listing] ========================= ///
  ApiStatus<List<GuestsModel>> _fetchedGuestsListing = ApiStatus.loading();
  ApiStatus<List<GuestsModel>> get fetchedGuestsListing =>
      _fetchedGuestsListing;

  void _configGuestsListing({required ApiStatus<List<GuestsModel>> state}) {
    _fetchedGuestsListing = state;
    SchedulerBinding.instance.addPostFrameCallback((e) {
      notifyListeners();
    });
  }

  @override
  Future<void> fetchGuestsListing({bool isRefreshing = false}) async {
    if (!isRefreshing) {
      _configGuestsListing(state: ApiStatus.loading());
    }
    final result =
        await _ref.read(guestsListingRepoProvider).fetchGuestsListing();
    _configGuestsListing(state: result);
  }
}
