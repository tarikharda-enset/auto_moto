// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:auto_moto/data/api.repository.dart';
import 'package:auto_moto/domain/user.model.dart';
import 'package:auto_moto/domain/voiture.model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LoginController extends AsyncNotifier<AuthUser> {
  @override
  AuthUser build() {
    return AuthUser();
  }

  void login(String email, String password) async {
    state.value?.email = email;
    final apiRepo = ref.read(apiRepositoryProvider);
    state = AsyncLoading();
    try {
      state = await AsyncValue.guard(() => apiRepo.login(email, password));
    } catch (ex, stack) {
      state = AsyncError(ex.toString(), stack);
    }
  }

  void logout() {
    state = AsyncValue.data(AuthUser());
  }
}

final authNotifierProvider = AsyncNotifierProvider<LoginController, AuthUser>(
  () => LoginController(),
);

class NavigationNotifier extends Notifier<int> {
  @override
  build() {
    int index = 0;
    return index;
  }

  void selectIndex(int index) {
    state = index;
  }
}

final navigationNotifierProvider = NotifierProvider<NavigationNotifier, int>(
  () {
    return NavigationNotifier();
  },
);

final vehiculesProvider = FutureProvider<List<Voiture>>((ref) {
  final apiProvider = ref.watch(apiRepositoryProvider);
  return apiProvider.getAllVoitures();
});
