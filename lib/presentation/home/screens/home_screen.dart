import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '/components/appbars/wit_appbar.dart';
import '/components/dialogs/k_dialog.dart';
import '/presentation/auth/notifier/auth_notifier.dart';
import '/services/dialog_service.dart';
import '/services/routing_service.dart';
import '/utils/constants/k_colors.dart';
import '/utils/constants/k_routes.dart';

class HomeScreen extends HookConsumerWidget {
  static const id = KRoutes.homeScreen;
  const HomeScreen({super.key});

  static final GlobalKey<ScaffoldState> drawerkey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: WitAppBar(
        title: "Hi there",
        shouldBack: false,
        leading: SizedBox.shrink(),
        actions: [
          IconButton(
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
              color: KColors.errorColor,
            ),
          ),
        ],
      ),
    );
  }
}
