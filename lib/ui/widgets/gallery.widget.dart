import 'package:auto_moto/application/providers/providers.dart';
import 'package:auto_moto/ui/widgets/vehicle_card.widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class GalleryWidget extends ConsumerWidget {
  const GalleryWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favorites = ref.watch(favoriteVehiculesProvider);

    if (favorites.isEmpty) {
      return const Center(child: Text('No favorites yet'));
    }

    return ListView.builder(
      itemCount: favorites.length,
      itemBuilder: (context, index) =>
          VehicleCardWithFavorite(voiture: favorites[index]),
    );
  }
}
