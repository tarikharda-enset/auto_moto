import 'package:auto_moto/data/api.repository.dart';
import 'package:auto_moto/domain/user.model.dart';
import 'package:auto_moto/domain/voiture.model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get_storage/get_storage.dart';

final searchQueryProvider = StateProvider<String>((ref) => '');

final vehiculesProvider = FutureProvider<List<Voiture>>((ref) {
  final apiRepo = ref.watch(apiRepositoryProvider);
  return apiRepo.getAllVoitures();
});

final filteredVehiculesProvider = Provider<List<Voiture>>((ref) {
  final query = ref.watch(searchQueryProvider).toLowerCase();
  final voituresAsync = ref.watch(vehiculesProvider);
  final voitures = voituresAsync.valueOrNull ?? [];

  if (query.isEmpty) return voitures;

  return voitures.where((v) {
    final matchesMarque = v.marque?.toLowerCase().contains(query) ?? false;
    final matchesModele = v.modele?.toLowerCase().contains(query) ?? false;
    final matchesType = v.type?.toLowerCase().contains(query) ?? false;
    return matchesMarque || matchesModele || matchesType;
  }).toList();
});

class FavoritesNotifier extends Notifier<Set<int>> {
  @override
  Set<int> build() {
    final saved = GetStorage().read<List>('favorites');
    return Set<int>.from(saved ?? []);
  }

  void toggle(int id) {
    final updated = Set<int>.from(state);
    if (updated.contains(id)) {
      updated.remove(id);
    } else {
      updated.add(id);
    }
    state = updated;
    GetStorage().write('favorites', updated.toList());
  }
}

final favoritesProvider =
    NotifierProvider<FavoritesNotifier, Set<int>>(() => FavoritesNotifier());

final favoriteVehiculesProvider = Provider<List<Voiture>>((ref) {
  final favorites = ref.watch(favoritesProvider);
  final voituresAsync = ref.watch(vehiculesProvider);
  final voitures = voituresAsync.valueOrNull ?? [];
  return voitures.where((v) => favorites.contains(v.id)).toList();
});

class LoginController extends AsyncNotifier<AuthUser> {
  @override
  AuthUser build() {
    return const AuthUser();
  }

  Future<void> login(String email, String password) async {
    final apiRepo = ref.read(apiRepositoryProvider);
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => apiRepo.login(email, password));
  }

  void logout() {
    state = const AsyncValue.data(AuthUser());
  }
}

final authNotifierProvider =
    AsyncNotifierProvider<LoginController, AuthUser>(() => LoginController());

class NavigationNotifier extends Notifier<int> {
  @override
  int build() {
    return 0;
  }

  void selectIndex(int index) {
    state = index;
  }
}

final navigationNotifierProvider =
    NotifierProvider<NavigationNotifier, int>(() => NavigationNotifier());
