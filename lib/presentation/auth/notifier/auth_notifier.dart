import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../../services/auth_service.dart';
import '../../../services/routing_service.dart';
import '../../../utils/constants/k_routes.dart';

final authNotifierProvider = ChangeNotifierProvider<AuthNotifier>((ref) {
  return AuthNotifier(ref);
});

class AuthNotifier extends ChangeNotifier {
  final Ref _ref;
  AuthNotifier(this._ref);

  // store user value here

  Future<void> fetchCurrentUser() async {
    await Future.delayed(
      const Duration(milliseconds: 1500),
      () async {
        String currentUser =
            await _ref.read(authServiceProvider).fetchCurrentUser();

        // await _ref.read(remoteConfigServiceProvider).checkforRestriction();
        await checkAppVersion();

        /// [fetch user data here]
        if (currentUser.isNotEmpty) {
          _ref.read(routingService).pushReplacement(KRoutes.homeScreen);
        } else {
          _ref
              .read(routingService)
              .pushReplacement(KRoutes.signInScreen, extra: false);
        }
      },
    );
  }

  // PackageInfo here
  PackageInfo? _packageInfo;
  PackageInfo? get packageInfo => _packageInfo;

  Future<void> checkAppVersion() async {
    PackageInfo info = await PackageInfo.fromPlatform();
    _packageInfo = info;
    SchedulerBinding.instance.addPostFrameCallback((e) {
      notifyListeners();
    });
  }
}
