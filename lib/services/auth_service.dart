import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'secure_storage_service.dart';

final authServiceProvider = Provider<AuthService>((ref) {
  return AuthService(ref);
});

class AuthService {
  final Ref _ref;
  AuthService(this._ref);

  Future<String> fetchCurrentUser() async {
    String uid =
        await _ref.read(localStorageServiceProvider).fetch(Keys.userId);
    return uid;
  }
}
